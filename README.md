# Time Capsule Chat App

A Flutter mobile application that allows users to send messages to their future selves. All messages are locked for 1 year before they can be read, creating a true time capsule experience.

## Features

- User Authentication (Email/Password via Firebase)
- Multiple message boards with different themes
- Real-time message updates with Firestore
- Time-locked messages (unlock after 1 year)
- User profile management
- Beautiful Catppuccin Mocha theme
- Responsive UI with smooth animations

## Firebase Security Rules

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

## Running the App

1. Make sure you've completed the Firebase setup above
2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

## Testing the Time Capsule Feature

For testing purposes, you can modify the unlock duration in `lib/services/firestore_service.dart`:

Change this line:
```dart
final unlockDate = now.add(const Duration(days: 365));
```

To unlock after 1 minute:
```dart
final unlockDate = now.add(const Duration(minutes: 1));
```

## Project Structure

```
lib/
├── config/
│   └── theme.dart              # Catppuccin Mocha color theme
├── models/
│   ├── user_model.dart         # User data model
│   ├── message_model.dart      # Message data model
│   └── board_model.dart        # Message board model
├── screens/
│   ├── auth/
│   │   ├── login_screen.dart   # Login page
│   │   └── register_screen.dart # Registration page
│   ├── splash_screen.dart      # Splash screen
│   ├── home_screen.dart        # Message boards list
│   ├── chat_screen.dart        # Chat/messaging interface
│   ├── profile_screen.dart     # User profile
│   └── settings_screen.dart    # Settings page
├── services/
│   ├── auth_service.dart       # Firebase Auth service
│   └── firestore_service.dart  # Firestore database service
├── firebase_options.dart       # Firebase configuration
└── main.dart                   # App entry point
```

## Color Theme

The app uses the beautiful Catppuccin Mocha color palette for a pleasant dark theme experience.
