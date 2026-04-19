# AI Explorer

Flutter app showcasing popular AI models with **Firebase Anonymous Auth** and **Firebase Realtime Database** (RTDB).

## Overview

- **App name**: AI Explorer
- **Package**: `com.authdemo.app`
- **State management**: `flutter_bloc`
- **Architecture**: Clean Architecture (feature-first) — see `flutter_starter_prompt.md`
- **Auth**: Firebase Anonymous Authentication
- **Database**: Firebase Realtime Database (`firebase_database`) — **not** Firestore

## Architecture

This repo follows:

`UI → BLoC → UseCase → Repository (abstract) → DataSource → Firebase RTDB`

See `flutter_starter_prompt.md` for the folder layout and conventions.

## Firebase setup

### Console checklist

- Enable **Anonymous Authentication** in Firebase Console → Auth → Sign-in method
- Create a **Realtime Database** (not Firestore)
- Import seed JSON (see below)
- Apply rules:

```json
{
  "rules": {
    "ai_models": {
      ".read": "auth != null",
      ".write": false
    }
  }
}
```

### Android config

This repo includes `android/app/google-services.json` and a matching `lib/firebase_options.dart`.

## Seed the Realtime Database

### Option A (recommended): Console import

Import `scripts/rtdb_seed_data.json` via Firebase Console → Realtime Database → Import JSON.

### Option B: Run the seed script (advanced)

The script validates the JSON and can optionally push via the RTDB REST API:

```bash
dart run scripts/seed_database.dart
FIREBASE_RTDB_URL="https://<db>.firebaseio.com" FIREBASE_AUTH_TOKEN="<token>" dart run scripts/seed_database.dart --push
```

## Run the app

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

## Feature list

- Anonymous sign-in on launch (Splash)
- Model catalog (Home): filter + search + animated grid
- Model detail: overview, pros/cons, use cases, implementation snippet (copy), API + pricing, share
- Global network awareness banner (offline/online)

## Folder structure (high level)

```
lib/
  app/
  core/
  features/
    auth/
    ai_models/
scripts/
```

# ai_explorer

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
