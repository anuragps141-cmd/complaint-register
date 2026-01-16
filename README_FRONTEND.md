# Complaint & Attendance Management System - Frontend

This is the Flutter Web Frontend for the Complaint & Attendance Management System.

## 🚀 Features

### Employee Portal
- **Dashboard**: View summary of complaints and attendance.
- **Complaints**: File new complaints (with image upload), view history, chat with admin.
- **Attendance**: Daily Check-in/Check-out, view attendance history.
- **Profile**: View and edit profile details.

### Admin Portal
- **Dashboard**: Analytics overview.
- **Employee Management**: Add, edit, remove employees.
- **Complaint Management**: Update status, reply to complaints.
- **Attendance Records**: Monitor all employee attendance.

## 🛠️ Tech Stack
- **Framework**: Flutter (Web)
- **Language**: Dart
- **State Management**: Provider
- **UI Components**: Material 3
- **Mock Backend**: `DataService` (Simulates API calls)

## 📂 Project Structure
```
lib/
├── config/           # Theme and API configuration
├── models/           # Data models (User, Complaint, Attendance)
├── providers/        # State management (ChangeNotifier)
├── screens/          # UI Screens
│   ├── admin/        # Admin specific screens
│   ├── auth/         # Login screen
│   └── employee/     # Employee specific screens
├── services/         # API / Data services (Mock implementation)
├── utils/            # Helpers (Responsive, Constants)
└── widgets/          # Reusable UI components
```

## 🔧 Setup & Run

1.  **Install Dependencies**:
    ```bash
    flutter pub get
    ```

2.  **Run on Web**:
    ```bash
    flutter run -d chrome
    ```

## 🔌 API Integration
The app currently uses `lib/services/data_service.dart` which mocks backend responses.
To connect to a real backend:
1.  Update `lib/config/api_config.dart` with your `baseUrl`.
2.  Refactor `DataService` to use `http` package and call the endpoints defined in `ApiConfig`.

## 📱 Responsiveness
The app is designed to work on:
- **Desktop**: Uses Navigation Rail and Grid layouts.
- **Mobile**: Uses Bottom Navigation Bar and List layouts.
