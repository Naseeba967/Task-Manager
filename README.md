# Task Manager

A beautiful and intuitive Task Manager application built with Flutter and Firebase. This app helps you organize your daily tasks with a clean, modern user interface.

## Features

-   **User Authentication**: Secure login and sign-up functionality using Firebase Authentication.
-   **Task Management**:
    -   **Add Tasks**: Quickly add new tasks via a convenient modal bottom sheet.
    -   **View Tasks**: See your tasks in a smooth, animated list.
    -   **Complete Tasks**: Mark tasks as done with a simple tap, featuring satisfying animations.
    -   **Delete Tasks**: Remove tasks you no longer need.
-   **Real-time Updates**: Changes are saved instantly.
-   **Modern UI**:
    -   Clean and minimalist design.
    -   Smooth animations for adding, deleting, and completing tasks.
    -   Responsive layout.

## Tech Stack

-   **Frontend**: [Flutter](https://flutter.dev/) (Dart)
-   **Backend**: [Firebase](https://firebase.google.com/) (Authentication, Firestore/Realtime Database implied)
-   **State Management**: `setState` (Simple and effective for this scale)
-   **Local Storage**: `shared_preferences` (For persisting simple states if used)

## Getting Started

Follow these instructions to get a copy of the project up and running on your local machine.

### Prerequisites

-   [Flutter SDK](https://docs.flutter.dev/get-started/install) installed.
-   A Firebase project set up.

### Installation

1.  **Clone the repository**:
    ```bash
    git clone <repository-url>
    cd task_manager
    ```

2.  **Install dependencies**:
    ```bash
    flutter pub get
    ```

3.  **Firebase Setup**:
    -   Create a project in the [Firebase Console](https://console.firebase.google.com/).
    -   Configure your Android/iOS apps in Firebase.
    -   Download `google-services.json` (for Android) and `GoogleService-Info.plist` (for iOS) and place them in their respective directories (`android/app/` and `ios/Runner/`).
    -   Enable **Authentication** (Email/Password) in the Firebase Console.

4.  **Run the app**:
    ```bash
    flutter run
    ```

## Project Structure

The project structure is organized as follows:

```
lib/
├── models/         # Data models (e.g., Task)
├── screen/         # UI Screens (Login, Home, Splash, etc.)
├── services/       # Business logic and API calls (Auth, TaskService)
├── utils/          # Helper functions and constants
├── widgets/        # Reusable UI components
└── main.dart       # Entry point of the application
```

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.
