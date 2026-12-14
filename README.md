<div align="center">
  <img src="assets/icon/icon_splash_screen.png" alt="ProTodo Logo" width="100" />
  <h1>ProTodo</h1>
  <p><strong>Master Your Productivity — Organize, Vocalize, and Automate with AI.</strong></p>

  <p>
    <img src="https://img.shields.io/badge/Flutter-Material%203-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter" />
    <img src="https://img.shields.io/badge/Dart-%5E3.12.2-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart" />
    <img src="https://img.shields.io/badge/State%20Management-BLoC%20%2F%20Cubit-00B4AB?style=for-the-badge" alt="BLoC / Cubit" />
    <img src="https://img.shields.io/badge/Local%20Storage-Hive-FFCA28?style=for-the-badge" alt="Hive" />
    <img src="https://img.shields.io/badge/Backend-Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black" alt="Firebase" />
    <img src="https://img.shields.io/badge/AI-Google%20Gemini-4285F4?style=for-the-badge&logo=googlegemini&logoColor=white" alt="Google Gemini" />
  </p>
</div>

**ProTodo** (`pro_todo`) is a cross-platform Flutter productivity application that brings together task management, offline-first local persistence with Hive, Firebase authentication, and AI-powered voice note capture using Speech-to-Text and Google Gemini. Speak naturally to create structured notes with smart dates, or organize your daily tasks from one clean Material 3 workspace.

---

## Features

- **Authentication & Account Flow**
  - Splash onboarding screen (`SplashScreen`) introducing the app workflow.
  - Email & Password Sign-Up and Login powered by `FirebaseAuth`.
  - Google Sign-In integration (`google_sign_in` v7+).
  - Forgot Password flow with Firebase password reset emails.

- **AI-Powered Voice & Smart Notes**
  - Hands-free voice recording via `speech_to_text` (configured with Arabic `ar_EG` locale support) alongside manual note creation.
  - Automatic AI note extraction via Google Gemini (`AiNote`): converts raw speech transcripts into a structured `NoteModel` JSON payload with a concise title, cleaned-up description, and resolved relative date/time (e.g., *"tomorrow"*, *"next week"*, *"at 9am"*).
  - Create, view, search, and delete notes with instant local persistence in Hive.

- **Task Management**
  - Create tasks with title, description, optional due date picker (with smart `Today` / `Tomorrow` formatting), and reminder toggle/time picker UI.
  - Toggle task completion status and delete tasks directly from the task list.

- **Home Dashboard & Navigation**
  - 4-tab bottom navigation (`Home`, `Note`, `Task`, `Profile`) preserving tab state with `IndexedStack`.
  - Productivity overview cards (`StatsGrid`) and quick section navigation.

- **Profile & Productivity Stats**
  - User profile header showing display name, email, avatar, email verification badge, and member-since date, with bottom sheets for editing profile details and updating avatars.
  - Live productivity counters (Completed Tasks, Pending Tasks, Total Notes) read directly from local Hive boxes.
  - Account & security controls, preferences UI, cloud sync action, and logout / account deletion confirmation flows.

- **Design System**
  - Custom Material 3 light theme (`AppTheme.lightTheme` & `AppColors`) featuring a Forest Green (`#234A27`) and Gold (`#DDAF37`) palette paired with `Nunito Sans` typography via `google_fonts`.

---

## Tech Stack & Key Packages

| Category | Packages / Technologies |
| --- | --- |
| **UI & Theme** | Flutter (Material 3), `google_fonts`, `font_awesome_flutter`, `cupertino_icons`, `gap`, `cached_network_image` |
| **State Management** | `flutter_bloc` (Cubit + custom `BlocObserverr`) |
| **Dependency Injection** | `get_it` |
| **Local Database** | `hive`, `hive_flutter` (+ `hive_generator`, `build_runner`) |
| **Backend & Auth** | `firebase_core`, `firebase_auth`, `cloud_firestore`, `google_sign_in` |
| **AI & Voice** | `google_generative_ai`, `speech_to_text` |
| **Networking & Utils** | `dio`, `pretty_dio_logger`, `intl`, `uuid` |

---

## Architecture & Project Structure

ProTodo follows a **feature-first layered architecture** separating shared infrastructure (`core/`) from UI modules (`feature/`):

- **State Management**: `flutter_bloc` Cubits (`NoteStateCubit`, `TaskCubit`, `LoginCubit`, `SignUpCubit`, `GoogleLoginCubit`, `ForgotPasswordCubit`) observed globally by `BlocObserverr`.
- **Dependency Injection**: `get_it` service locator configured in `lib/core/dependance_injection/di.dart` to register Hive boxes (`task`, `note`), `LoginService` (`LoginRepo`), and `AiNote`.
- **Local Persistence**: Hive type adapters generated for `NoteModel` (`typeId: 0`) and `TaskModel` (`typeId: 1`).
- **Routing**: Centralized named routing via `AppRouter` and `Routes`.

```text
lib/
├── main.dart                     # App initialization (Hive, Firebase, DI, BlocObserver)
├── todo_dev.dart                 # Root MaterialApp configuration
├── bloc_observerr.dart           # Global BLoC/Cubit state & error observer
├── firebase_options.dart         # FlutterFire platform configuration
├── core/
│   ├── bloc/                     # Auth Cubits (login, sign up, Google login, forgot password)
│   ├── dependance_injection/     # GetIt service locator setup (di.dart)
│   ├── helpers/                  # Navigation extensions & font weight helpers
│   ├── model/                    # Hive models & generated adapters (NoteModel, TaskModel)
│   ├── routing/                  # AppRouter & route constants
│   ├── servise/                  # AI note assistant (AiNote) & Firebase auth repo
│   └── theme/                    # AppColors & Material 3 AppTheme
└── feature/
    ├── screens/
    │   ├── auth/                 # Splash, Login, Sign Up, and Forgot Password screens
    │   ├── home/                 # Home dashboard, stats grid, and bottom navigation bar
    │   ├── note_screen/          # Notes list, AI voice capture sheet, search & cubit
    │   ├── task_screen.dart/     # Task list, add task screen, and TaskCubit
    │   └── profile/              # Profile header, live stats, preferences & account sheets
    └── widget/                   # Shared reusable UI widgets
```

---

## Getting Started

### Prerequisites

- **Flutter SDK** compatible with Dart `^3.12.2`
- **Firebase CLI** & **FlutterFire CLI** (`dart pub global activate flutterfire_cli`)
- **Android Studio** / **Xcode** for building on Android or iOS
- A **Google AI Studio (Gemini) API Key**

### Installation

1. **Clone the repository**

   ```bash
   git clone https://github.com/badri784/Production-Todo.git
   cd Production-Todo
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Generate Hive adapters** *(required if you modify `NoteModel` or `TaskModel`)*

   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Configure Firebase**

   Run FlutterFire CLI to generate `lib/firebase_options.dart` for your Firebase project:

   ```bash
   flutterfire configure
   ```

   In your Firebase Console, enable **Email/Password** and **Google** under **Authentication → Sign-in method**.

5. **Configure the Gemini API Key**

   Set your Google AI Studio Gemini API key inside `lib/core/servise/ai_assestant/class_ai_note.dart`.

   > **Security Note:** Do not commit production API keys to source control. For production builds, pass secrets via `--dart-define` (e.g., `String.fromEnvironment('GEMINI_API_KEY')`) or environment configuration rather than hardcoding them in Dart files.

6. **Run the application**

   ```bash
   flutter run
   ```

---

## Platform Permissions

Voice note capture requires microphone and speech recognition permissions on mobile platforms:

- **Android** (`android/app/src/main/AndroidManifest.xml`):
  - `android.permission.RECORD_AUDIO`
  - `android.permission.INTERNET`
  - `android.permission.BLUETOOTH`, `android.permission.BLUETOOTH_ADMIN`, `android.permission.BLUETOOTH_CONNECT` (for Bluetooth audio input during speech recognition)

- **iOS** (`ios/Runner/Info.plist`):
  - Ensure `NSMicrophoneUsageDescription` and `NSSpeechRecognitionUsageDescription` are properly paired with descriptive strings in `Info.plist` so iOS grants microphone and speech recognition access.

---

## Roadmap / Future Improvements

- [ ] Move Gemini API key to secure `--dart-define` / `.env` configuration
- [ ] Connect Home dashboard `StatsGrid` to live Hive task counts
- [ ] Full Cloud Firestore sync for tasks and notes across devices
- [ ] Local push notifications for scheduled task reminders
- [ ] Dynamic Dark Mode and multi-language localization support

---

## Contributing & Author

Contributions are welcome! To contribute:

1. Fork the repository
2. Create a feature branch (`git checkout -b feat/your-feature`)
3. Commit your changes (`git commit -m "feat: add your feature"`)
4. Push to your branch and open a Pull Request

**Author:** [badri784](https://github.com/badri784)  
**Repository:** [Production-Todo](https://github.com/badri784/Production-Todo)
