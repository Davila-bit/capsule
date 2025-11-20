# Firebase Manual Setup Guide

Follow these steps to complete the Firebase configuration for your Time Capsule app.

## Step 1: Enable Authentication

1. Go to: https://console.firebase.google.com/project/capsule-timecapsule/authentication
2. Click **"Get Started"** (if you haven't set up Auth yet)
3. Click on the **"Sign-in method"** tab
4. Find **"Email/Password"** in the list
5. Click on it and toggle **"Enable"**
6. Click **"Save"**

## Step 2: Create Firestore Database

1. Go to: https://console.firebase.google.com/project/capsule-timecapsule/firestore
2. Click **"Create database"**
3. Select **"Start in test mode"** (we'll add proper security rules next)
4. Choose your location (select the one closest to you, e.g., `us-central`)
5. Click **"Enable"**

## Step 3: Update Firestore Security Rules

1. Once Firestore is created, click on the **"Rules"** tab
2. Replace the default rules with:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null && request.auth.uid == userId;
    }

    match /messages/{messageId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null;
      allow update: if request.auth != null;
    }
  }
}
```

3. Click **"Publish"**

## Step 4: Add Web App Configuration

1. Go to: https://console.firebase.google.com/project/capsule-timecapsule/settings/general
2. Scroll down to **"Your apps"**
3. Click the **Web icon** `</>`
4. Enter app nickname: **"Time Capsule Web"**
5. Click **"Register app"**
6. You'll see a Firebase config object that looks like this:

```javascript
const firebaseConfig = {
  apiKey: "AIza...",
  authDomain: "capsule-timecapsule.firebaseapp.com",
  projectId: "capsule-timecapsule",
  storageBucket: "capsule-timecapsule.appspot.com",
  messagingSenderId: "123456789",
  appId: "1:123456789:web:abc123"
};
```

7. **IMPORTANT**: Update `lib/firebase_options.dart` with these values:

Open `lib/firebase_options.dart` and update the `web` constant:

```dart
static const FirebaseOptions web = FirebaseOptions(
  apiKey: 'YOUR_API_KEY_HERE',           // Replace with your apiKey
  appId: 'YOUR_APP_ID_HERE',             // Replace with your appId
  messagingSenderId: 'YOUR_SENDER_ID',   // Replace with your messagingSenderId
  projectId: 'capsule-timecapsule',
  authDomain: 'capsule-timecapsule.firebaseapp.com',
  storageBucket: 'capsule-timecapsule.appspot.com',
);
```

## Step 5: (Optional) Add Android App

If you want to run on Android:

1. Same settings page, click the **Android icon**
2. Package name: `com.example.capsule`
3. Click **"Register app"**
4. Download `google-services.json`
5. Place it in `android/app/` directory
6. Update the `android` section in `lib/firebase_options.dart` with the config

## Step 6: (Optional) Add iOS App

If you want to run on iOS:

1. Same settings page, click the **iOS icon**
2. Bundle ID: `com.example.capsule`
3. Click **"Register app"**
4. Download `GoogleService-Info.plist`
5. Place it in `ios/Runner/` directory
6. Update the `ios` section in `lib/firebase_options.dart` with the config

## Step 7: Test the App

1. Make sure you've updated `lib/firebase_options.dart` with your web config
2. Run:
   ```bash
   flutter pub get
   flutter run -d chrome
   ```

3. Create a test account and try sending a message!

## Troubleshooting

### "FirebaseException: Missing or insufficient permissions"
- Make sure you've updated the Firestore security rules (Step 3)
- Make sure you're logged in when trying to access data

### "Firebase not initialized"
- Make sure you've updated `lib/firebase_options.dart` with your actual Firebase config
- Make sure the `projectId` matches your Firebase project

### "Platform not supported"
- Update the platform-specific config in `lib/firebase_options.dart` for the platform you're testing on

## Quick Test Mode (For Testing Time Capsule Feature)

To test the time capsule unlock feature without waiting 1 year:

1. Open `lib/services/firestore_service.dart`
2. Find line 14:
   ```dart
   final unlockDate = now.add(const Duration(days: 365));
   ```
3. Change to:
   ```dart
   final unlockDate = now.add(const Duration(minutes: 1));
   ```
4. Now messages will unlock after 1 minute instead of 1 year!

## Summary

The key file you need to edit is **`lib/firebase_options.dart`**. Get your Firebase config from the Firebase Console and replace the placeholder values.

That's it! Your Time Capsule app should be ready to run.
