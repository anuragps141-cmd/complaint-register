# Deployment Guide

## 1. Firebase Setup (Required)
Since this app uses Firebase Backend, you must configure it.

### A. Create Project
1. Go to [Firebase Console](https://console.firebase.google.com).
2. Create a new project "complaint-register-app".
3. Enable **Authentication** (Email/Password provider).
4. Enable **Firestore Database** (Start in Test Mode).
5. Enable **Storage** (for images).

### B. Configuration
#### Method 1: FlutterFire CLI (Recommended)
1. Install CLI: `npm install -g firebase-tools`
2. Login: `firebase login`
3. Activate FlutterFire: `dart pub global activate flutterfire_cli`
4. Configure:
   ```bash
   flutterfire configure
   ```
   Select your project and platforms (Android, iOS, Web).
   This will generate `lib/firebase_options.dart`.

#### Method 2: Manual (Android/iOS)
- **Android**: Download `google-services.json` and place in `android/app/`.
- **iOS**: Download `GoogleService-Info.plist` and place in `ios/Runner/`.

## 2. Web Deployment

### Build
Run the following command to build the web bundle:
```bash
flutter build web --release
```
The output will be in `build/web`.

### Deploy to Firebase Hosting
1. Initialize Firebase in your project root:
   ```bash
   firebase init hosting
   ```
   - Select "Use an existing project".
   - detailed: "What do you want to use as your public directory?" -> `build/web`
   - "Configure as a single-page app?" -> `Yes`
2. Deploy:
   ```bash
   firebase deploy
   ```

## 3. Security Rules
Copy these rules to your Firestore Rules tab in Firebase Console:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users: Users can read/write their own profile. Admin can read all.
    match /users/{userId} {
      allow read: if request.auth != null && (request.auth.uid == userId || get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'admin');
      allow write: if request.auth != null && request.auth.uid == userId;
    }

    // Complaints: Employees can create. Admins can update status.
    match /complaints/{complaintId} {
      allow create: if request.auth != null;
      allow read: if request.auth != null;
      allow update: if request.auth != null && (resource.data.createdBy == request.auth.uid || get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'admin');
    }

    // Attendance
    match /attendance/{userId}/records/{date} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```
