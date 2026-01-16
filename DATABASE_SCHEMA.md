# Database Schema & API Structure

## Overview
The application uses **Firebase Firestore** as the backend database. This NoSQL document-oriented database provides real-time updates and scalability.

## Data Structure

### 1. Users Collection
**Collection Path:** `/users`
**Document ID:** `uid` (Firebase Auth UID)

| Field | Type | Description |
|-------|------|-------------|
| `uid` | String | Unique Identifier (PK) |
| `name` | String | Full Name |
| `email` | String | Email Address |
| `role` | String | "admin" or "employee" |
| `department` | String | Employee Department |
| `employeeId` | String | Internal Employee ID |
| `createdAt` | Timestamp | Account creation date |

### 2. Complaints Collection
**Collection Path:** `/complaints`
**Document ID:** Auto-generated UUID

| Field | Type | Description |
|-------|------|-------------|
| `id` | String | Unique Complaint ID |
| `title` | String | Short title of complaint |
| `category` | String | e.g., "Hardware", "Software", "Facilities" |
| `description` | String | Detailed description |
| `status` | String | "Pending", "In Progress", "Resolved", "Rejected" |
| `priority` | String | "Low", "Medium", "High" |
| `imageUrl` | String | URL to proof image (optional) |
| `createdBy` | String | UID of the employee |
| `createdAt` | Timestamp | Submission time |
| `updatedAt` | Timestamp | Last status update time |
| `comments` | Array | List of comment objects (optional) |

### 3. Attendance Collection
**Collection Path:** `/attendance`
**Document ID:** `uid` (Keyed by User)

**Subcollection:** `/attendance/{uid}/records`
**Document ID:** `YYYY-MM-DD` (Date String)

| Field | Type | Description |
|-------|------|-------------|
| `date` | String | "YYYY-MM-DD" |
| `inTime` | String | Check-in timestamp (ISO/Format) |
| `outTime` | String | Check-out timestamp (ISO/Format) |
| `status` | String | "Present", "Late", "Half-Day" |
| `location` | String | Check-in location string |

## API "Endpoints" (Firestore Interactions)

Since this is a Serverless architecture, there are no traditional REST endpoints (like `GET /api/users`). Instead, the client interacts directly with Firestore using the SDK.

### User Operations
- **Get Profile:** `getDocument('users/{uid}')`
- **Update Profile:** `updateDocument('users/{uid}', data)`

### Complaint Operations
- **Create Complaint:** `addDocument('complaints', data)`
- **List All (Admin):** `getCollection('complaints')` (Real-time Stream)
- **List Mine (Employee):** `query('complaints', where('createdBy', '==', uid))` (Real-time Stream)
- **Update Status:** `updateDocument('complaints/{id}', {status: 'newStatus'})`

### Attendance Operations
- **Check-in:** `setDocument('attendance/{uid}/records/{date}', data)`
- **Check-out:** `updateDocument('attendance/{uid}/records/{date}', {outTime: ...})`
- **View History:** `getSubCollection('attendance/{uid}/records')`

## Authentication Logic
Authentication is handled via **Firebase Auth**:
1. User enters Email/Password.
2. App calls `auth.signInWithEmailAndPassword()`.
3. On success, `onAuthStateChanged` stream fires.
4. App fetches User Profile from Firestore using `uid`.
5. Role-based routing directs to Admin or Employee Dashboard.
