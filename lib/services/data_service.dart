import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/complaint_model.dart';
import '../models/attendance_model.dart';
import '../models/user_model.dart';

class DataService {
  static final DataService _instance = DataService._internal();

  factory DataService() {
    return _instance;
  }

  DataService._internal();

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // --- Employee CRUD ---

  Future<List<UserModel>> getEmployees() async {
    try {
      QuerySnapshot snapshot = await _firestore
          .collection('users')
          .where('role', isEqualTo: 'employee')
          .get();

      return snapshot.docs.map((doc) {
        return UserModel.fromJson(doc.data() as Map<String, dynamic>);
      }).toList();
    } catch (e) {
      debugPrint('Error fetching employees: $e');
      return [];
    }
  }

  Future<void> addEmployee(UserModel user) async {
    try {
      // Note: Ideally, user creation (Auth) should happen in AuthService.
      // This might just act as saving the user profile if created elsewhere or sync.
      // For now, we assume this saves the user profile to Firestore.
      await _firestore.collection('users').doc(user.id).set(user.toJson());
    } catch (e) {
      debugPrint('Error adding employee: $e');
      rethrow;
    }
  }

  Future<void> updateEmployee(UserModel user) async {
    try {
      await _firestore.collection('users').doc(user.id).update(user.toJson());
    } catch (e) {
      debugPrint('Error updating employee: $e');
      rethrow;
    }
  }

  Future<void> deleteEmployee(String id) async {
    try {
      // Note: Deleting from Auth is separate and requires Admin SDK or Cloud Functions usually.
      // We only delete the Firestore document here.
      await _firestore.collection('users').doc(id).delete();
    } catch (e) {
      debugPrint('Error deleting employee: $e');
      rethrow;
    }
  }

  // --- Complaint CRUD ---

  Future<List<ComplaintModel>> getComplaints({String? employeeId}) async {
    try {
      Query query = _firestore
          .collection('complaints')
          .orderBy('createdAt', descending: true);

      if (employeeId != null) {
        query = query.where('employeeId', isEqualTo: employeeId);
      }

      QuerySnapshot snapshot = await query.get();

      return snapshot.docs.map((doc) {
        return ComplaintModel.fromJson(doc.data() as Map<String, dynamic>);
      }).toList();
    } catch (e) {
      debugPrint('Error fetching complaints: $e');
      return [];
    }
  }

  Future<void> addComplaint(ComplaintModel complaint) async {
    try {
      await _firestore
          .collection('complaints')
          .doc(complaint.id)
          .set(complaint.toJson());
    } catch (e) {
      debugPrint('Error adding complaint: $e');
      rethrow;
    }
  }

  Future<void> updateComplaintStatus(String id, String status) async {
    try {
      Map<String, dynamic> updateData = {'status': status};
      if (status == 'Resolved') {
        updateData['dateResolved'] = Timestamp.now();
      } else {
        updateData['dateResolved'] = null;
      }

      await _firestore.collection('complaints').doc(id).update(updateData);
    } catch (e) {
      debugPrint('Error updating complaint status: $e');
      rethrow;
    }
  }

  Future<void> addMessageToComplaint(
    String complaintId,
    Message message,
  ) async {
    try {
      await _firestore.collection('complaints').doc(complaintId).update({
        'messages': FieldValue.arrayUnion([message.toJson()]),
      });
    } catch (e) {
      debugPrint('Error adding message: $e');
      rethrow;
    }
  }

  // --- Attendance CRUD ---

  Future<List<AttendanceModel>> getAttendance({String? employeeId}) async {
    try {
      Query query = _firestore
          .collection('attendance')
          .orderBy('date', descending: true);

      if (employeeId != null) {
        query = query.where('employeeId', isEqualTo: employeeId);
      }

      QuerySnapshot snapshot = await query.get();

      return snapshot.docs.map((doc) {
        return AttendanceModel.fromJson(doc.data() as Map<String, dynamic>);
      }).toList();
    } catch (e) {
      debugPrint('Error fetching attendance: $e');
      return [];
    }
  }

  Future<void> checkIn(String employeeId) async {
    try {
      DateTime now = DateTime.now();
      DateTime todayStart = DateTime(now.year, now.month, now.day);
      DateTime todayEnd = todayStart.add(const Duration(days: 1));

      // Check if already checked in
      QuerySnapshot existing = await _firestore
          .collection('attendance')
          .where('employeeId', isEqualTo: employeeId)
          .where('date', isGreaterThanOrEqualTo: Timestamp.fromDate(todayStart))
          .where('date', isLessThan: Timestamp.fromDate(todayEnd))
          .get();

      if (existing.docs.isNotEmpty) {
        return; // Already checked in
      }

      String id = _firestore.collection('attendance').doc().id;
      AttendanceModel attendance = AttendanceModel(
        id: id,
        employeeId: employeeId,
        date: now,
        checkInTime: now,
        status: 'Present',
      );

      await _firestore
          .collection('attendance')
          .doc(id)
          .set(attendance.toJson());
    } catch (e) {
      debugPrint('Error checking in: $e');
      rethrow;
    }
  }

  Future<void> checkOut(String employeeId) async {
    try {
      DateTime now = DateTime.now();
      DateTime todayStart = DateTime(now.year, now.month, now.day);
      DateTime todayEnd = todayStart.add(const Duration(days: 1));

      QuerySnapshot existing = await _firestore
          .collection('attendance')
          .where('employeeId', isEqualTo: employeeId)
          .where('date', isGreaterThanOrEqualTo: Timestamp.fromDate(todayStart))
          .where('date', isLessThan: Timestamp.fromDate(todayEnd))
          .get();

      if (existing.docs.isNotEmpty) {
        String docId = existing.docs.first.id;
        await _firestore.collection('attendance').doc(docId).update({
          'checkOutTime': Timestamp.fromDate(now),
        });
      }
    } catch (e) {
      debugPrint('Error checking out: $e');
      rethrow;
    }
  }
}
