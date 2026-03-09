# Starry Catch

An e-learning mobile application with two user roles: **Student** and **Teacher**. Students can browse and enroll in paid courses, attend live classes, and communicate with teachers through real-time chat and video meetings.

---

## Table of Contents

1. [Features](#features)
2. [Tech Stack](#tech-stack)
3. [Prerequisites](#prerequisites)
4. [Setup & Installation](#setup--installation)
5. [Project Structure](#project-structure)
6. [Architecture](#architecture)
7. [Entry Points & Dependency Injection](#entry-points--dependency-injection)
8. [Environment Configuration](#environment-configuration)
9. [Running the App](#running-the-app)

---

## Features

- User authentication (Student and Teacher roles)
- Course browsing, enrollment, and favorites
- Student dashboard with enrolled courses
- Teacher course and student management
- Real-time chat and message history
- Video conferencing / live meeting sessions
- Push notifications
- Error handling and loading indicators

---

## Tech Stack

### Frontend (Mobile)

| | |
|---|---|
| **Framework** | Flutter `v3.41.1` (Stable) |
| **Language** | Dart `v3.11.0` |
| **Architecture** | Clean Architecture + BLoC Pattern |
| **State Management** | BLoC / Provider |
| **Networking** | Dio (REST API HTTP client) |
| **Dependency Injection** | GetIt (Service Locator) |

### Backend

| | |
|---|---|
| **Framework** | Spring Boot |
| **Communication** | RESTful API with JSON |

---

## Prerequisites

Before setting up the project, ensure the following are installed on your machine:

- **Flutter SDK:** `3.41.1`
- **Dart SDK:** `3.11.0` (bundled with Flutter)
- **IDE:** [Android Studio](https://developer.android.com/studio) or [VS Code](https://code.visualstudio.com/)
- **Device:** Android/iOS emulator or a physical device with USB debugging enabled

Verify your Flutter environment:

```bash
flutter doctor
```

> Resolve all issues reported by `flutter doctor` before proceeding to ensure a smooth build process.

---

## Setup & Installation

### 1. Clone the Repository

```bash
git clone https://github.com/fusionbuild/starry-app.git
cd starry-app
```

### 2. Configure Environment

The app requires an environment config file to connect to the backend.

- Copy `config/development_example.json` and rename it to `config/development.json`
- Update the `API_BASE_URL` value with the correct backend URL
- Contact the project admin if you don't have the API base URL

```json
{
  "API_BASE_URL": "https://your-backend-url.com"
}
```

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Run the App

```bash
flutter run
```

Select your emulator or connected device. The app will launch automatically.

> For environment-specific runs, see the [Running the App](#running-the-app) section below.

---

## Project Structure

```text
assets/                          # Images, fonts, and localization files
lib/
├── app/
│   ├── routing/                 # Route definitions
│   └── config/                  # Environment config & app constants
│
├── dependencies/                # GetIt dependency injection registrations
│
├── core/                        # Shared infrastructure (cross-cutting concerns)
│   ├── themes/                  # Global design system
│   ├── network/                 # Dio client, interceptors, API setup
│   ├── logger/                  # Internal logging utility
│   ├── errors/                  # Custom exceptions and failures
│   └── components/              # App-wide reusable UI components
│
├── feature/                     # Feature-based modules
│   └── [feature_name]/          # e.g. auth, dashboard, chat
│       ├── data/
│       │   ├── models/          # DTOs (JSON serialization)
│       │   ├── repositories/    # Repository implementations
│       │   └── services/        # API (Dio) & local cache providers
│       ├── domain/
│       │   └── models/          # Business entities (pure Dart)
│       └── ui/
│           └── [screen]/
│               ├── bloc/        # State management (events & states)
│               └── widgets/     # Screen-specific UI components
│
├── app.dart
├── bootstrap.dart               # Shared app initialization
├── main_development.dart        # Entry point – development
└── main_staging.dart            # Entry point – staging/production
```

---

## Architecture

This project follows a **Feature-First Clean Architecture**. Each feature module is self-contained with its own data, domain, and UI layers — promoting high cohesion and low coupling.

### Layers per Feature

| Layer | Location | Responsibility |
|-------|----------|----------------|
| **Domain** | `feature/[name]/domain` | Business entities (pure Dart). *Recommended: add UseCases here for business logic.* |
| **Data** | `feature/[name]/data` | API/local services, DTOs, repository implementations |
| **Presentation** | `feature/[name]/ui` | BLoC state management, screens, and feature-specific widgets |

### Global Layers

| Layer | Responsibility |
|-------|----------------|
| **App** | Routing and global configuration |
| **Core** | Low-level infrastructure — network, logging, error handling |
| **Dependencies** | Centralized GetIt service locator for all features |

---

## Entry Points & Dependency Injection

### Entry Points

| File | Purpose |
|------|---------|
| `main_development.dart` | UI development with mock/static data. No backend connection. |
| `main_staging.dart` | Connects to real backend API. Used for staging and production. |
| `bootstrap.dart` | Shared initialization called by all entry points (bindings, config, DI, `runApp()`). |

### Dependency Injection (GetIt)

| File | Description |
|------|-------------|
| `inject_dependencies.dart` | Determines which dependency set to load based on environment. |
| `dependencies_dev.dart` | Registers mock/fake implementations for development. |
| `dependencies_production.dart` | Registers real API implementations for staging/production. |
| `shared_dependencies.dart` | Registers dependencies shared across all environments. |

---

## Environment Configuration

Config files are located in the `config/` directory. Both files share the same structure — only the URL value differs.

| File | Used For |
|------|----------|
| `config/development.json` | Development / staging backend |
| `config/production.json` | Production backend |

```json
{
  "API_BASE_URL": "https://example.com"
}
```

---

## Running the App

### Option 1: VS Code Launch Configurations — Recommended

> **Recommended for team usage.** Predefined configurations in `.vscode/launch.json` handle entry points and environment config automatically — no need to memorize CLI flags.

| Config Name | Entry Point | Config File | Mode | Use Case |
|-------------|-------------|-------------|------|----------|
| `starry-app (Dev-Debug)` | `main_development.dart` | `development.json` | Debug | Daily UI development with mock data |
| `starry-app (Prod-Backend-Debug Mode)` | `main_staging.dart` | `production.json` | Debug | Backend integration testing |
| `starry-app (profile mode)` | `main_staging.dart` | — | Profile | Performance benchmarking |
| `starry-app (Prod Release)` | `main_staging.dart` | `production.json` | Release | Production build |

`.vscode/launch.json`:

```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "starry-app (Dev-Debug)",
      "request": "launch",
      "type": "dart",
      "args": ["--dart-define-from-file=config/development.json"],
      "program": "lib/main_development.dart"
    },
    {
      "name": "starry-app (Prod-Backend-Debug Mode)",
      "request": "launch",
      "type": "dart",
      "args": ["--dart-define-from-file=config/production.json"],
      "program": "lib/main_staging.dart"
    },
    {
      "name": "starry-app (profile mode)",
      "request": "launch",
      "type": "dart",
      "flutterMode": "profile",
      "program": "lib/main_staging.dart"
    },
    {
      "name": "starry-app (Prod Release)",
      "request": "launch",
      "type": "dart",
      "flutterMode": "release",
      "args": ["--dart-define-from-file=config/production.json"],
      "program": "lib/main_staging.dart"
    }
  ]
}
```

### Option 2: Flutter CLI

```bash
# Development — mock data, no backend
flutter run -t lib/main_development.dart --dart-define-from-file=config/development.json

# Staging — real backend (dev config)
flutter run -t lib/main_staging.dart --dart-define-from-file=config/development.json

# Staging — real backend (production config)
flutter run -t lib/main_staging.dart --dart-define-from-file=config/production.json

# Production release build (APK)
flutter build apk --release -t lib/main_staging.dart --dart-define-from-file=config/production.json
```

---

## Quick Reference

| Task | VS Code Config |
|------|----------------|
| Daily UI development | `starry-app (Dev-Debug)` |
| Testing with real backend | `starry-app (Prod-Backend-Debug Mode)` |
| Performance testing | `starry-app (profile mode)` |
| Production release | `starry-app (Prod Release)` |