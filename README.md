🚀 DevOps Monitoring App

A Flutter-based mobile application that demonstrates a DevOps monitoring dashboard UI, designed with scalable architecture and clean navigation flow.
This project is developed as part of Mobile App Development – Phase 1 evaluation.

📱 Project Overview

The DevOps Monitoring App is a frontend-focused mobile application that simulates monitoring of DevOps metrics such as CPU usage and RAM usage.
The app follows best practices in Flutter architecture, with clear separation of concerns and future backend extensibility.

🛠️ Tech Stack
Layer	Technology
Frontend	Flutter (Material UI)
Language	Dart
Architecture	Layered (Screens, Services, Components)
Backend	Planned (Future Scope)
Version Control	Git & GitHub
🏗️ Project Architecture
devops_monitoring_app/
│
├── lib/
│   ├── screens/
│   │   ├── splash_screen.dart
│   │   ├── login_screen.dart
│   │   └── dashboard_screen.dart
│   │
│   ├── services/
│   │   └── mock_data_service.dart
│   │
│   ├── widgets/
│   │   └── metric_card.dart
│   │
│   └── main.dart
│
├── backend/
│   └── README.md
│
├── test/
├── pubspec.yaml
└── README.md


✔ Clear frontend structure
✔ Backend separation prepared for scalability

🔀 Navigation Flow
Splash Screen
     ↓
Login Screen
     ↓
Dashboard Screen


Smooth navigation using Navigator

Secure flow using pushReplacement

Back navigation intentionally restricted after login

🎨 UI Screens
1️⃣ Splash Screen

App branding

Auto-navigation to login screen

2️⃣ Login Screen

Email & password fields

Reusable input and button components

Form validation (basic)

3️⃣ Dashboard Screen

CPU Usage Card

RAM Usage Card

Modern card-based UI

Clean and minimal design

🧩 Reusable Components

Metric Cards

Buttons

Input Fields

App Bars

All components are designed to be reusable and scalable.

📦 Backend (Future Scope)

The backend/ folder is reserved for future development.

Planned features:

REST APIs for DevOps metrics

Authentication services

Database integration

(Current phase focuses on frontend architecture and UI)

🧪 Mock Data

Metrics are currently generated using mock services

This allows UI testing without backend dependency

🔐 Version Control

Git repository initialized properly

Meaningful commits

.gitignore configured for Flutter projects

GitHub used for collaboration and tracking

▶️ How to Run the Project
flutter pub get
flutter run


Ensure:

Flutter SDK installed

Emulator or physical device connected

📌 Evaluation Mapping

✔ Tech Stack & Architecture
✔ Frontend Folder Structure
✔ Navigation Flow
✔ UI Components
✔ Code Quality & Consistency
✔ Git Usage

📈 Future Enhancements

Real-time DevOps data integration

Backend APIs using Node.js / Spring Boot

Authentication with Firebase

Charts and graphs

Dark mode support

👩‍💻 Developer

Mowlika M
Mobile App Development – Phase 1
