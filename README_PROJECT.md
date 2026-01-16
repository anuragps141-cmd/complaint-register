# Complaint, Employee & Attendance Management System

A Flutter Web Frontend application for managing employees, complaints, and attendance.

## Features

### Employee Module
- **Dashboard**: View summary of complaints and attendance.
- **Complaint Management**: Register complaints with title, category, description. View status and chat with admin.
- **Attendance**: Check-in/Check-out and view history.
- **Profile**: View and edit profile.

### Admin Module
- **Dashboard**: Analytics (Total employees, complaints, etc.).
- **Employee Management**: Add/Remove employees.
- **Complaint Management**: View all complaints, filter by status, update status, reply to messages.
- **Attendance Report**: View attendance logs for all employees.

## Setup

1. **Install Dependencies**:
   ```bash
   flutter pub get
   ```

2. **Run the App**:
   ```bash
   flutter run -d chrome
   ```

## Login Credentials (Mock)

- **Admin**: `admin@gmail.com` / `admin123`
- **Employee**: `employee@gmail.com` / `employee123`

## Architecture

- **State Management**: Provider
- **Navigation**: Named Routes
- **Services**: Mock Data Service simulating API calls.
- **UI**: Material 3 with Google Fonts.

## Folder Structure
- `lib/config`: Theme and UI configurations.
- `lib/models`: Data models.
- `lib/providers`: State management logic.
- `lib/screens`: UI screens for Auth, Admin, and Employee.
- `lib/services`: Mock API and Auth services.
- `lib/widgets`: Reusable UI components.
