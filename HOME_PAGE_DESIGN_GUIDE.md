# 📋 HOME PAGE DESIGN & IMPLEMENTATION GUIDE

## 1. OVERVIEW

The Home Page is the central dashboard for the Complaint Register application. It serves as the primary interface for both employees and administrators, providing real-time updates, quick access to key features, and visual status indicators.

### Key Features:
- **Real-time Firestore integration** for live data updates
- **Role-based UI** (Employee vs Admin views)
- **Attendance tracking** with check-in/check-out functionality
- **Complaint dashboard** with status filtering
- **Interactive summary cards** showing key metrics
- **Responsive mobile-first design** using Material Design 3

---

## 2. LAYOUT STRUCTURE

### 2.1 AppBar (Height: 56dp)
```
┌─────────────────────────────────────────────────────┐
│ Complaint Register  [Notifications Badge] [Avatar ▼] │
└─────────────────────────────────────────────────────┘
```

**Components:**
- Title: "Complaint Register"
- Notifications icon with badge (count)
- Profile avatar (clickable dropdown menu)

**Functionality:**
- Avatar tap → Profile menu (Profile, Settings, Logout)
- Notifications → Shows notification list
- Logout → Firebase Auth logout

---

### 2.2 Welcome Section (Height: 140dp)
```
┌────────────────────────────────────────┐
│ Welcome, John!            [Checked In] │
│ Engineering Department                  │
│ Dec 12, 2024        In: 09:30         │
└────────────────────────────────────────┘
```

**Features:**
- User name (first name only)
- Department from UserModel
- Current date (formatted: MMM d, y)
- Attendance status badge (Checked In / Not Checked In)
- Check-in time if available

**Real-time Updates:**
- Uses `StreamBuilder` with `streamTodayAttendance()`
- Updates whenever attendance record changes

---

### 2.3 Summary Cards (2x2 Grid)
**Employee View:**
```
┌──────────┐  ┌──────────┐
│ 📋 5     │  │ ⏳ 2     │
│ My       │  │ Pending  │
│Complaints│  │          │
└──────────┘  └──────────┘

┌──────────┐  ┌──────────┐
│ ✅ 3     │  │ 📅Present│
│ Resolved │  │ Today    │
│          │  │          │
└──────────┘  └──────────┘
```

**Admin View:**
```
┌──────────┐  ┌──────────┐
│ 👥 250   │  │ 📋 48    │
│ Total    │  │ Total    │
│Employees │  │Complaints│
└──────────┘  └──────────┘

┌──────────┐  ┌──────────┐
│ ⏳ 8      │  │ 👤 5     │
│ Pending  │  │ Today's  │
│          │  │ Absentees│
└──────────┘  └──────────┘
```

**Properties:**
- Title, Count, Icon, Color per card
- Border with subtle shadow
- Real-time count updates via Firestore streams

---

### 2.4 Quick Actions (2x2 Grid)
**Employee View:**
```
┌──────────┐  ┌──────────┐
│ ➕       │  │ ✓        │
│ New      │  │ Mark     │
│Complaint │  │Attendance│
└──────────┘  └──────────┘

┌──────────┐  ┌──────────┐
│ 📄       │  │ 👤       │
│ View     │  │ My       │
│Complaints│  │ Profile  │
└──────────┘  └──────────┘
```

**Admin View:**
```
┌──────────┐  ┌──────────┐
│ 📊       │  │ 👥       │
│ Reports  │  │ Employees│
│          │  │          │
└──────────┘  └──────────┘

┌──────────┐  ┌──────────┐
│ 🔍       │  │ ⚙️       │
│ Search   │  │ Settings │
│ Employees│  │          │
└──────────┘  └──────────┘
```

**Interaction:**
- Tap → Navigates to respective page
- Visual feedback on tap
- Color-coded by action type

---

### 2.5 Attendance Check-in/out Widget (Height: 120dp)
```
State 1: Not checked in
┌──────────────────────────────┐
│ Attendance Check-in/out      │
│ ┌────────────────────────┐   │
│ │  Check In (Green)      │   │
│ └────────────────────────┘   │
└──────────────────────────────┘

State 2: Checked in, not out
┌──────────────────────────────┐
│ Attendance Check-in/out      │
│ ┌────────────────────────┐   │
│ │  Check Out (Red)       │   │
│ └────────────────────────┘   │
└──────────────────────────────┘

State 3: Checked in & out
┌──────────────────────────────┐
│ Attendance Check-in/out      │
│ Check In: 09:30  →  Check Out│
│ (Green background, read-only)│
└──────────────────────────────┘
```

**Functionality:**
- `checkIn()` - Records entry time + location
- `checkOut()` - Records exit time
- Real-time state updates via `streamTodayAttendance()`
- Success/failure snackbar feedback

---

### 2.6 Recent Complaints List
```
┌─────────────────────────────────────┐
│ Recent Complaints                   │
├─────────────────────────────────────┤
│ ┌────────────────────────────────┐  │
│ │ WiFi Issue          [Pending] │  │
│ │ IT & Infrastructure          │  │
│ │ No internet connection...    │  │
│ │ Dec 10, 2024    [HIGH]       │  │
│ └────────────────────────────────┘  │
│                                     │
│ ┌────────────────────────────────┐  │
│ │ Broken Chair        [Resolved]│  │
│ │ Facilities                   │  │
│ │ Chair in meeting room B...   │  │
│ │ Dec 8, 2024     [MEDIUM]    │  │
│ └────────────────────────────────┘  │
└─────────────────────────────────────┘
```

**Card Contents:**
- Complaint title (truncated, max 1 line)
- Category (small text)
- Status badge (color-coded)
- Description (truncated, max 2 lines)
- Created date + Priority badge

**Status Colors:**
- Pending → Amber (#FFC107)
- In-Progress → Blue (#2196F3)
- Resolved → Green (#4CAF50)
- Rejected → Red (#F44336)

**Real-time Updates:**
- Uses `streamRecentComplaints(limit: 5)`
- Displays latest 5 complaints
- Auto-updates when status changes

---

### 2.7 Footer
```
┌──────────────┬──────────────┬──────────────┐
│ ⚙️            │ 👤            │ ❓            │
│ Settings     │ Profile      │ Help         │
└──────────────┴──────────────┴──────────────┘
```

---

## 3. DATA MODELS

### 3.1 UserModel
```dart
class UserModel {
  final String uid;              // Firebase Auth UID
  final String name;             // Full name
  final String email;
  final String role;             // 'employee' or 'admin'
  final String department;       // e.g., "Engineering"
  final String employeeId;       // e.g., "EMP001"
  final String? profileUrl;      // Avatar image URL
  final DateTime createdAt;

  bool get isAdmin => role == 'admin';
  bool get isEmployee => role == 'employee';
}
```

**Firestore Path:** `users/{uid}`

---

### 3.2 ComplaintModel
```dart
class ComplaintModel {
  final String id;               // Firestore doc ID
  final String title;
  final String category;         // e.g., "IT", "Facilities"
  final String description;
  final String status;           // pending|in-progress|resolved|rejected
  final String priority;         // high|medium|low
  final String createdBy;        // User UID
  final String? assignedTo;      // Admin UID (optional)
  final DateTime createdAt;
  final DateTime? updatedAt;

  bool get isPending => status == 'pending';
  bool get isHighPriority => priority == 'high';
}
```

**Firestore Path:** `complaints/{docId}`

---

### 3.3 AttendanceModel
```dart
class AttendanceModel {
  final String uid;              // User UID
  final String date;             // yyyy-MM-dd format
  final String? inTime;          // HH:mm:ss format
  final String? outTime;
  final String status;           // present|absent|leave
  final String? location;        // GPS location or office name
  final String? imageUrl;        // Selfie/photo for attendance

  bool get isCheckedIn => inTime != null;
  bool get isCheckedOut => outTime != null;
}
```

**Firestore Path:** `attendance/{uid}/records/{date}`

---

## 4. FIRESTORE INTEGRATION

### 4.1 Service Methods

#### User Operations
```dart
// Get single user (one-time fetch)
Future<UserModel?> getUserById(String uid)

// Real-time user stream
Stream<UserModel?> streamUser(String uid)

// Create new user
Future<void> createUser(UserModel user)

// Update user profile
Future<void> updateUser(String uid, Map<String, dynamic> data)
```

#### Complaint Operations
```dart
// Create new complaint
Future<String?> createComplaint(ComplaintModel complaint)

// Get user's complaints (real-time)
Stream<List<ComplaintModel>> streamMyComplaints(String userId)

// Get recent complaints system-wide
Stream<List<ComplaintModel>> streamRecentComplaints({int limit = 5})

// Get complaint counts
Stream<int> streamComplaintCount()
Stream<int> streamMyComplaintCount(String userId)

// Update complaint status
Future<void> updateComplaintStatus(String complaintId, String newStatus)
```

#### Attendance Operations
```dart
// Get today's attendance
Future<AttendanceModel?> getTodayAttendance(String uid)

// Real-time today's attendance
Stream<AttendanceModel?> streamTodayAttendance(String uid)

// Check in
Future<bool> checkIn(String uid, String location)

// Check out
Future<bool> checkOut(String uid)

// Get absentees
Future<List<String>> getTodayAbsentees()
Stream<int> streamTodayAbsentees()
```

### 4.2 Firestore Collection Structure

```
database
├── users/
│   ├── user1_uid/
│   │   ├── uid: "user1_uid"
│   │   ├── name: "John Smith"
│   │   ├── email: "john@company.com"
│   │   ├── role: "employee"
│   │   ├── department: "Engineering"
│   │   ├── employeeId: "EMP001"
│   │   ├── profileUrl: "https://..."
│   │   └── createdAt: Timestamp
│   └── user2_uid/...
│
├── complaints/
│   ├── complaint1_id/
│   │   ├── id: "complaint1_id"
│   │   ├── title: "WiFi Issue"
│   │   ├── category: "IT"
│   │   ├── description: "No internet connection..."
│   │   ├── status: "pending"
│   │   ├── priority: "high"
│   │   ├── createdBy: "user1_uid"
│   │   ├── assignedTo: "admin_uid" (optional)
│   │   ├── createdAt: Timestamp
│   │   └── updatedAt: Timestamp
│   └── complaint2_id/...
│
└── attendance/
    ├── user1_uid/
    │   └── records/
    │       ├── 2024-12-12/
    │       │   ├── uid: "user1_uid"
    │       │   ├── date: "2024-12-12"
    │       │   ├── inTime: "09:30:00"
    │       │   ├── outTime: "17:45:00"
    │       │   ├── status: "present"
    │       │   ├── location: "Office"
    │       │   └── imageUrl: "https://..."
    │       └── 2024-12-11/...
    └── user2_uid/...
```

---

## 5. FIRESTORE SECURITY RULES

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {

    // Users: User can read/write own, Admin can read all
    match /users/{userId} {
      allow read: if request.auth.uid == userId ||
                    isAdmin(request.auth.uid);
      allow write: if request.auth.uid == userId ||
                     isAdmin(request.auth.uid);
    }

    // Complaints: Create own, Read own/assigned, Admin full access
    match /complaints/{docId} {
      allow create: if request.auth != null &&
                       request.resource.data.createdBy == request.auth.uid;
      allow read: if request.auth.uid == resource.data.createdBy ||
                     request.auth.uid == resource.data.assignedTo ||
                     isAdmin(request.auth.uid);
      allow update: if request.auth.uid == resource.data.createdBy ||
                       isAdmin(request.auth.uid);
    }

    // Attendance: User own records, Admin read all
    match /attendance/{userId}/records/{date} {
      allow read: if request.auth.uid == userId ||
                     isAdmin(request.auth.uid);
      allow write: if request.auth.uid == userId;
    }

    // Helper function
    function isAdmin(uid) {
      return get(/databases/$(database)/documents/users/$(uid)).data.role == 'admin';
    }
  }
}
```

---

## 6. UI RULES & STYLING

### 6.1 Color Palette
```
Primary Colors:
  Blue: #2196F3
  Green: #4CAF50
  Orange: #FF9800
  Purple: #9C27B0

Status Colors:
  Pending: Amber #FFC107
  In-Progress: Blue #2196F3
  Resolved: Green #4CAF50
  Rejected: Red #F44336

Neutral:
  Background: #F5F5F5
  Card: White #FFFFFF
  Text: #212121
  Muted: #757575
```

### 6.2 Typography
- App Title: Bold 20dp
- Section Headers: Bold 16dp
- Card Titles: Bold 14dp
- Card Subtitles: Regular 12dp
- Button Text: Bold 14dp
- Captions: Regular 11dp

### 6.3 Spacing
- Page padding: 16dp
- Section gap: 24dp
- Card spacing: 12dp
- Element padding: 8-16dp

### 6.4 Shadows & Borders
- Cards: 1px light border + subtle shadow
- Buttons: No shadow (flat design)
- Selected: Slightly darker border

---

## 7. RESPONSIVE DESIGN

### Mobile-First Approach
- Base design for 360dp width (smallest phones)
- Scales to tablet (600dp+) with expanded layouts

### Breakpoints
```
Mobile: < 600dp    (1-column layouts)
Tablet: >= 600dp   (2-column layouts)
Large:  >= 840dp   (3-column layouts)
```

---

## 8. ROLE-BASED CUSTOMIZATION

### Employee View
**Summary Cards:** My Complaints, Pending, Resolved, Today's Status
**Quick Actions:** New Complaint, Mark Attendance, View Complaints, My Profile
**Attendance:** Can check in/out
**Complaints:** Can create and view own complaints

### Admin View
**Summary Cards:** Total Employees, Total Complaints, Pending, Today's Absentees
**Quick Actions:** Reports, Employees, Search, Settings
**Attendance:** Can view all attendance records
**Complaints:** Can assign, update status, resolve complaints
**Employees:** Can view and manage employee records

---

## 9. NAVIGATION FLOW

```
Home (Authenticated User)
├── AppBar Avatar → Profile Menu
│   ├── View Profile → ProfilePage
│   ├── Settings → SettingsPage
│   └── Logout → LoginPage
│
├── Quick Actions
│   ├── New Complaint → ComplaintFormPage
│   ├── Mark Attendance → AttendanceCheckInPage
│   ├── View Complaints → ComplaintsListPage
│   └── My Profile / Reports → ProfilePage / ReportsPage
│
└── Footer
    ├── Settings → SettingsPage
    ├── Profile → ProfilePage
    └── Help → HelpPage
```

---

## 10. OPTIONAL FEATURES

### 10.1 Geolocation for Attendance
```dart
// Add to pubspec.yaml
geolocator: ^9.0.0

// In checkIn():
final position = await Geolocator.getCurrentPosition();
final location = '${position.latitude},${position.longitude}';
```

### 10.2 Selfie Capture for Attendance
```dart
// Add to pubspec.yaml
image_picker: ^1.0.0
camera: ^0.10.0

// In checkIn():
final XFile? image = await _picker.pickImage(source: ImageSource.camera);
// Upload to Firebase Storage
```

### 10.3 Local Notifications
```dart
// Add to pubspec.yaml
flutter_local_notifications: ^16.0.0

// Show daily reminder at 9:00 AM
```

---

## 11. PERFORMANCE CONSIDERATIONS

### Optimization Techniques
1. **Stream Pagination**: Load 5 complaints at a time
2. **Lazy Loading**: Use StreamBuilder for real-time updates
3. **Image Caching**: Cache profile avatars and complaint photos
4. **Indexing**: Create Firestore indexes for frequently queried fields
5. **Offline Support**: Use Cloud Firestore offline persistence

### Firestore Indexes
```
Collection: complaints
Fields to index:
  1. createdBy + createdAt (for user's complaints)
  2. status + createdAt (for pending complaints)
  3. assignedTo + status (for admin dashboard)
```

---

## 12. TESTING CHECKLIST

- [ ] Home page loads with user data
- [ ] Summary cards update in real-time
- [ ] Check-in/out buttons work correctly
- [ ] Complaint list shows recent complaints
- [ ] Status color badges display correctly
- [ ] Quick action buttons navigate properly
- [ ] Profile menu opens and closes
- [ ] Logout functionality works
- [ ] Role-based UI renders correctly
- [ ] Responsive on various screen sizes
- [ ] Offline mode shows cached data
- [ ] Error messages display gracefully

