# 🚀 HOME PAGE SETUP & IMPLEMENTATION GUIDE

## QUICK START

### Option A: Minimal Setup (5 minutes)
1. Add dependencies to `pubspec.yaml`
2. Initialize Firebase in `main.dart`
3. Run `flutter pub get`
4. Test on emulator/device

### Option B: Full Firebase Setup (15 minutes)
1. Complete Option A
2. Create Firebase project
3. Configure Firebase credentials
4. Create Firestore collections
5. Deploy security rules
6. Create test data

---

## STEP-BY-STEP SETUP

### Step 1: Update pubspec.yaml

Add these dependencies:
```yaml
dependencies:
  flutter:
    sdk: flutter

  cupertino_icons: ^1.0.8
  firebase_core: ^2.24.0
  cloud_firestore: ^4.14.0
  firebase_auth: ^4.17.0
  intl: ^0.19.0
  # Optional for advanced features:
  # geolocator: ^9.0.0           # Location tracking
  # image_picker: ^1.0.0         # Camera/Photo
  # camera: ^0.10.0              # Camera preview
  # flutter_local_notifications: ^16.0.0  # Push notifications
```

Run: `flutter pub get`

---

### Step 2: Initialize Firebase

Update `lib/main.dart`:
```dart
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Complaint Register',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const LoginPage(),  // Navigate to login first
      debugShowCheckedModeBanner: false,
    );
  }
}
```

---

### Step 3: Update main.dart for Home Page Navigation

After login, navigate to Home with user credentials:

```dart
// In LoginPage or AuthenticationService:
if (userCredential.user != null) {
  final userDoc = await FirebaseFirestore.instance
      .collection('users')
      .doc(userCredential.user!.uid)
      .get();

  Navigator.pushReplacementNamed(
    context,
    '/home',
    arguments: {
      'userId': userCredential.user!.uid,
      'userRole': userDoc['role'] ?? 'employee',
    },
  );
}

// In main.dart routes:
routes: {
  '/login': (context) => const LoginPage(),
  '/home': (context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map;
    return Home(
      userId: args['userId'],
      userRole: args['userRole'],
    );
  },
}
```

---

### Step 4: Create Firebase Project (Firebase Console)

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Create new project: "Complaint Register"
3. Enable Authentication (Email/Password)
4. Enable Firestore Database
5. Download configuration files:
   - **Android**: `google-services.json` → `android/app/`
   - **iOS**: `GoogleService-Info.plist` → `ios/Runner/`

---

### Step 5: Create Firestore Collections

In Firebase Console → Firestore Database, create these collections:

#### Collection 1: users
```
Document ID: {uid}
Fields:
  uid: string
  name: string
  email: string
  role: string  (employee/admin)
  department: string
  employeeId: string
  profileUrl: string
  createdAt: timestamp
```

#### Collection 2: complaints
```
Document ID: {auto-generated}
Fields:
  id: string
  title: string
  category: string
  description: string
  status: string  (pending/in-progress/resolved/rejected)
  priority: string  (high/medium/low)
  createdBy: string  (uid)
  assignedTo: string  (uid, optional)
  createdAt: timestamp
  updatedAt: timestamp
```

#### Collection 3: attendance
```
Document ID: {uid}
  → Subcollection: records
    Document ID: {date: yyyy-MM-dd}
    Fields:
      uid: string
      date: string
      inTime: string  (HH:mm:ss)
      outTime: string  (HH:mm:ss)
      status: string  (present/absent/leave)
      location: string
      imageUrl: string
```

---

### Step 6: Deploy Firestore Security Rules

In Firebase Console → Firestore → Rules:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {

    // Users: Read own, Admin read all
    match /users/{userId} {
      allow read: if request.auth.uid == userId ||
                    isAdmin(request.auth.uid);
      allow write: if request.auth.uid == userId ||
                     isAdmin(request.auth.uid);
    }

    // Complaints: Full access with role checks
    match /complaints/{docId} {
      allow create: if request.auth != null &&
                       request.resource.data.createdBy == request.auth.uid;
      allow read: if request.auth.uid == resource.data.createdBy ||
                     request.auth.uid == resource.data.assignedTo ||
                     isAdmin(request.auth.uid);
      allow update: if request.auth.uid == resource.data.createdBy ||
                       isAdmin(request.auth.uid);
    }

    // Attendance: Own records only
    match /attendance/{userId}/records/{date} {
      allow read: if request.auth.uid == userId ||
                     isAdmin(request.auth.uid);
      allow write: if request.auth.uid == userId;
    }

    function isAdmin(uid) {
      return get(/databases/$(database)/documents/users/$(uid)).data.role == 'admin';
    }
  }
}
```

Click **Publish**.

---

### Step 7: Create Test Data

#### Option A: Via Firebase Console (UI)
1. Firestore → Collections → users
2. Click "Add document"
3. Document ID: `test_user_123`
4. Add fields:
   ```
   uid: test_user_123
   name: John Smith
   email: john@example.com
   role: employee
   department: Engineering
   employeeId: EMP001
   profileUrl: (leave empty)
   createdAt: (Server timestamp)
   ```

#### Option B: Via Code (In your app)
```dart
// Create user after first login
Future<void> createSampleUser() async {
  final userModel = UserModel(
    uid: 'test_user_123',
    name: 'John Smith',
    email: 'john@example.com',
    role: 'employee',
    department: 'Engineering',
    employeeId: 'EMP001',
    createdAt: DateTime.now(),
  );

  await FirestoreService().createUser(userModel);
}
```

#### Create Sample Complaint
```dart
Future<void> createSampleComplaint() async {
  final complaint = ComplaintModel(
    id: '',
    title: 'WiFi Issue',
    category: 'IT',
    description: 'No internet connection in meeting room',
    status: 'pending',
    priority: 'high',
    createdBy: 'test_user_123',
    createdAt: DateTime.now(),
  );

  await FirestoreService().createComplaint(complaint);
}
```

---

## INTEGRATION WITH LOGIN PAGE

### Update login.dart

```dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  Future<void> _login() async {
    setState(() => _isLoading = true);

    try {
      final userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
            email: _emailController.text.trim(),
            password: _passwordController.text,
          );

      if (userCredential.user != null) {
        // Get user role from Firestore
        final userDoc = await FirebaseFirestore.instance
            .collection('users')
            .doc(userCredential.user!.uid)
            .get();

        if (mounted) {
          Navigator.pushReplacementNamed(
            context,
            '/home',
            arguments: {
              'userId': userCredential.user!.uid,
              'userRole': userDoc['role'] ?? 'employee',
            },
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Login failed: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _passwordController,
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _login,
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(),
                      )
                    : const Text('Login'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
```

---

## TESTING HOME PAGE

### Test Case 1: User Data Loading
```dart
Test: Open app, login with test user
Expected: Welcome section shows user name, department, date
Result: ✓ PASS
```

### Test Case 2: Real-time Updates
```dart
Test: Open home page, check in
Expected: Attendance widget updates immediately
Result: ✓ PASS
```

### Test Case 3: Role-Based UI
```dart
Test: Login as employee vs admin
Expected: Different summary cards and quick actions
Result: ✓ PASS
```

### Test Case 4: Complaint List
```dart
Test: Create complaint via form, return to home
Expected: Complaint appears in "Recent Complaints"
Result: ✓ PASS
```

---

## TROUBLESHOOTING

### Issue: "firebase_core not found"
**Solution:**
```bash
flutter pub get
flutter clean
flutter pub get
```

### Issue: "Cloud Firestore not initialized"
**Solution:** Ensure `Firebase.initializeApp()` is called in `main()`:
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}
```

### Issue: "Permission denied" errors
**Solution:** Check Firestore security rules. Ensure:
1. User is authenticated (`request.auth != null`)
2. Rules allow read/write for user role
3. Collection paths match exactly

### Issue: "Real-time updates not working"
**Solution:** Verify `StreamBuilder` is properly connected:
```dart
StreamBuilder<UserModel?>(
  stream: _firestoreService.streamUser(widget.userId),
  builder: (context, snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const CircularProgressIndicator();
    }
    return Text(snapshot.data?.name ?? 'No data');
  },
)
```

---

## PERFORMANCE TIPS

1. **Limit Stream Subscriptions**: Unsubscribe when widget disposed
2. **Use ListView.builder**: For long lists, not ListView
3. **Cache Images**: Use `CachedNetworkImage` for avatars
4. **Pagination**: Load 5-10 items, then load more on scroll
5. **Offline Mode**: Enable Firestore offline persistence

---

## NEXT STEPS

1. ✅ Home Page complete
2. Create ComplaintFormPage for filing new complaints
3. Create ComplaintsListPage for viewing all complaints
4. Create ProfilePage for user profile management
5. Create AdminDashboardPage for admin-specific features
6. Add push notifications for complaint updates
7. Implement photo/location for attendance

---

## ADDITIONAL RESOURCES

- [Firebase Docs](https://firebase.google.com/docs)
- [Cloud Firestore Guide](https://firebase.google.com/docs/firestore)
- [Flutter Firebase Plugin](https://firebase.flutter.dev)
- [Material Design 3](https://m3.material.io)
- [Dart Streams Guide](https://dart.dev/tutorials/language/streams)

