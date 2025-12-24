# KarmaHealth Ecosystem - Developer Quick Start

This document provides the exact steps to run the complete KarmaHealth Ecosystem (Backend, Web Admin, and Mobile App) on your local machine.

---

### **Prerequisites**

- Node.js
- Flutter SDK
- An Android Emulator or connected device
- A running PostgreSQL instance with the credentials configured in `karma_health_backend/.env`.

---

### **Step 1: Start the Backend Server**

*(This must be running first)*

Open a new terminal:

```bash
cd karma_health_backend
npm install
node server.js
```

**Expected Output:**
```
Backend server listening on port 3000
Connected to KarmaHealth DB
```

---

### **Step 2: Start the Web Admin Panel**

Open a **second** terminal:

```bash
cd karma_health_admin
npm install
npm run dev
```

Open your browser to the URL provided (usually `http://localhost:3001`).

---

### **Step 3: Run the Flutter Mobile App**

Open a **third** terminal:

```bash
cd karma_health_app
flutter pub get
flutter run
```

Select your running Android Emulator or a connected device when prompted.

---

### **Login Cheat Sheet**

**Mobile App (`karma_health_app`):**
- **[Mock User]**: Logs you in as a `FITNESS_USER`.
- **[Mock Patient]**: Logs you in as a `PATIENT`.
- **[Mock Doctor]**: Logs you in as a `DOCTOR`.
- **[Mock Admin]**: Logs you in as a `SUPER_ADMIN` (for testing API calls, though most admin tasks are on the web panel).

**Web Admin Panel (`http://localhost:3001`):
- **Login as Admin**: Logs you in as a `SUPER_ADMIN` to manage users.
- **Login as Doctor**: Logs you in as a `DOCTOR` to see appointments.

### **Core Workflow Test: Promoting a User**

1.  **On the Web Admin Panel**, log in as `Admin`.
2.  In the user table, find a user with the `FITNESS_USER` role and click **"Promote to Patient"**.
3.  **On the Mobile App**, log in with the **"Mock User"** button (which corresponds to the user you just promoted).
4.  **Verify**: The app should now automatically redirect you to the `PatientHome` screen instead of the `FitnessHome` screen. This confirms the entire ecosystem is connected.
