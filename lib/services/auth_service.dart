import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../utils/constants.dart';

class AuthService with ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  UserModel? _currentUser;
  bool _isLoading = false;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;

  // Login with Email & Password
  Future<bool> login(String email, String password) async {
    try {
      _isLoading = true;
      notifyListeners();

      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Fetch user details from Firestore
      DocumentSnapshot userDoc = await _firestore
          .collection('users')
          .doc(userCredential.user!.uid)
          .get();

      if (userDoc.exists) {
        _currentUser = UserModel.fromJson(
          userDoc.data() as Map<String, dynamic>,
        );
        notifyListeners();
        return true;
      } else {
        // If user authenticates but has no Firestore doc (shouldn't happen ideally)
        debugPrint('User authenticated but no Firestore document found.');
        await _auth.signOut();
        return false;
      }
    } on FirebaseAuthException catch (e) {
      debugPrint('FirebaseAuthException: ${e.message}');
      return false;
    } catch (e) {
      debugPrint('Error: $e');
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Signup with Email, Password & Name
  Future<bool> signup(String email, String password, String name) async {
    try {
      _isLoading = true;
      notifyListeners();

      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);

      // Create User Model
      UserModel newUser = UserModel(
        id: userCredential.user!.uid,
        email: email,
        name: name,
        role: AppConstants.roleEmployee, // Default role
      );

      // Save user to Firestore
      await _firestore
          .collection('users')
          .doc(userCredential.user!.uid)
          .set(newUser.toJson());

      _currentUser = newUser;
      notifyListeners();
      return true;
    } on FirebaseAuthException catch (e) {
      debugPrint('FirebaseAuthException: ${e.message}');
      return false;
    } catch (e) {
      debugPrint('Error: $e');
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Logout
  Future<void> logout() async {
    await _auth.signOut();
    _currentUser = null;
    notifyListeners();
  }

  // Check current auth state (useful for persistent login)
  Future<void> checkAuthState() async {
    User? user = _auth.currentUser;
    if (user != null) {
      try {
        DocumentSnapshot userDoc = await _firestore
            .collection('users')
            .doc(user.uid)
            .get();

        if (userDoc.exists) {
          _currentUser = UserModel.fromJson(
            userDoc.data() as Map<String, dynamic>,
          );
          notifyListeners();
        }
      } catch (e) {
        debugPrint('Error checking auth state: $e');
      }
    }
  }

  // Seed Admin Account
  Future<void> createAdminAccountIfNotExist() async {
    try {
      // Attempt to create the admin user
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(
            email: 'admin@gmail.com',
            password: 'admin123',
          );

      // If successful (didn't throw), create the Firestore document
      UserModel adminUser = UserModel(
        id: userCredential.user!.uid,
        email: 'admin@gmail.com',
        name: 'Admin',
        role: AppConstants.roleAdmin,
      );

      await _firestore
          .collection('users')
          .doc(userCredential.user!.uid)
          .set(adminUser.toJson());

      debugPrint('Admin account created successfully.');

      // Sign out immediately so the app doesn't start logged in as admin automatically
      // unless that's desired behavior.
      // Given "prevent duplicate creation", we just want it to exist.
      await _auth.signOut();
    } on FirebaseAuthException catch (e) {
      if (e.code == 'email-already-in-use') {
        debugPrint('Admin account already exists. Skipping creation.');
      } else {
        debugPrint('Error creating admin account: ${e.message}');
      }
    } catch (e) {
      debugPrint('Unexpected error creating admin account: $e');
    }
  }
}
