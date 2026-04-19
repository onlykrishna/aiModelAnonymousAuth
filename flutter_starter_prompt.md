<!--
This file is intentionally checked into the repo root.
It defines architecture and conventions the app must follow.
-->

# Flutter Project Starter Prompt

> **Purpose:** This document is a scaffolding prompt for AI coding agents. Provide this at the start of any new Flutter project to enforce consistent architecture, patterns, and conventions.

---

## 1. Architecture Overview

This project follows **Clean Architecture** with **feature-first folder structure**, **BLoC state management**, and **GetIt dependency injection**.

### Dependency Flow
```
UI (Pages/Widgets) → BLoC → UseCase → Repository (abstract) → DataSource → External Service
```

### Folder Structure
```
lib/
├── main.dart                         # Entry point
├── locator.dart                      # GetIt DI setup
├── app/
│   └── presentation/ui/
│       └── app.dart                  # Root MaterialApp with MultiBlocProvider
├── core/
│   ├── error_handling/
│   │   ├── failure.dart              # Failure abstract class + typed failures
│   │   ├── exceptions.dart           # ServerException
│   │   └── typedef.dart              # ResultFuture<T> typedef
│   ├── usecase/
│   │   └── usecase.dart              # UseCase<Type, Params> interface
│   ├── routes/
│   │   ├── router.dart               # GoRouter configuration
│   │   ├── route_names.dart          # Static route name constants
│   │   └── route_pages.dart          # GoRoute definitions with builders
│   ├── network_manager/
│   │   └── network_service.dart      # Connectivity singleton
│   ├── theme/
│   │   ├── app_colors.dart           # Color constants + extensions
│   │   └── app_font.dart             # Font styles + chainable extensions
│   ├── utils/
│   │   ├── app_constants.dart        # App-wide constants
│   │   ├── app_text.dart             # UI string constants
│   │   ├── app_helper.dart           # Utility methods (dialogs, formatters)
│   │   ├── app_logger.dart           # Logger wrapper
│   │   └── environment.dart          # Environment enum (local, test, prod)
│   └── widgets/                      # Shared reusable widgets
├── features/
│   └── <feature_name>/
│       ├── data/
│       │   ├── entity/               # @JsonSerializable entities
│       │   ├── data_source/          # Abstract interface + implementations
│       │   └── repository/           # Repository implementations
│       ├── domain/
│       │   ├── model/                # @freezed domain models
│       │   ├── repository/           # Abstract repository interfaces
│       │   └── usecases/             # UseCase implementations
│       └── presentation/
│           ├── bloc/
│           │   └── <bloc_name>/
│           │       ├── <name>_bloc.dart
│           │       ├── <name>_event.dart   # part of bloc
│           │       └── <name>_state.dart   # part of bloc
│           └── ui/                   # Pages and feature-specific widgets
└── l10n/                             # Localization ARB files
```

---

## 2. Core Foundation Rules (must follow)

1. **Domain models are Freezed, entities are JsonSerializable** — never mix them.
2. **Repository implementations wrap all calls in try/catch** and return `Either<Failure, T>`.
3. **BLoCs use `result.fold()`** to handle Either results.
4. **One UseCase = one operation**.
5. **Data source interfaces use `abstract interface class`**.
6. **Events and states use `part of` with sealed classes**.
7. **Pages own their feature-scoped BLoCs** via `BlocProvider` unless explicitly app-level.

