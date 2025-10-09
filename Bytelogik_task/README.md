# Flutter Login Signup App with Hive

A Flutter application with user authentication and counter functionality using Hive for local storage and Riverpod for state management, featuring a modern and beautiful UI.

## Setup Instructions

1. **Install Dependencies**
   - Run `flutter pub get` to install dependencies.
   - Run `flutter pub run build_runner build` to generate `user.g.dart` for Hive.

2. **Run the App**
   - Run `flutter run` to start the app on mobile or web (e.g., `flutter run -d chrome`).

## Features
- User registration and login using Hive for local storage
- Counter functionality with increment, decrement, and reset buttons
- Riverpod state management
- Beautiful, responsive UI with gradient backgrounds, card layouts, and animated buttons
- Password hashing using SHA-256
- Compatible with mobile and web

## Notes
- User data is stored locally in Hive, ensuring compatibility across platforms.
- Passwords are hashed using the `crypto` package for security.
- Run `flutter pub run build_runner build` whenever `user.dart` is modified.
- The UI features gradient backgrounds, animated buttons, and modern typography.