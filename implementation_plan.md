# Aptitude Flutter Implementation Plan (Clean Architecture)

## 1. Project Structure
We will follow the Clean Architecture pattern, organizing the code into `core` and `features`.

```text
lib/
├── core/
│   ├── error/
│   ├── usecases/
│   ├── utils/
│   ├── widgets/
│   └── theme/
├── features/
│   ├── auth/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   ├── exchange/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   └── profile/
│       ├── data/
│       ├── domain/
│       └── presentation/
└── injection_container.dart
```

## 2. Design System Implementation
We will implement the "Soft Modernist" aesthetic from the Stitch project.
- **Theme:** Create a `AppTheme` class in `core/theme/app_theme.dart`.
- **Colors:** Define `AppColors` in `core/theme/app_colors.dart`.
- **Typography:** Use `GoogleFonts.plusJakartaSans`.

## 3. Core Components
- **Networking:** Setup `Dio` or `http` (for now we can use mock data).
- **Service Locator:** Use `GetIt` for dependency injection.
- **Routing:** Use `GoRouter` for navigation between the 46 screens.

## 4. Initial Features
We've implemented the foundational layers for:
1.  **Auth Feature:**
    *   **Domain:** `UserEntity`, `AuthRepository`, `LoginUseCase`.
    *   **Data:** `UserModel`, `AuthRemoteDataSource` (mock), `AuthRepositoryImpl`.
2.  **Exchange Feature:**
    *   **Domain:** `SkillEntity`, `ExchangeRepository`, `GetSkillsUseCase`.
    *   **Data:** `SkillModel`, `ExchangeRemoteDataSource` (mock), `ExchangeRepositoryImpl`.

## 5. Screen Implementation (Phase 1)
- `WelcomeScreen`: [COMPLETED]
- `DiscoveryFeedScreen`: [COMPLETED UI, needs Bloc integration]
- `TrustProfileScreen`: [TODO]

---
**Next Steps:**
1. Implement **State Management** (Provider or BLoC) to connect the UI to the Data layer.
2. Develop the **Profile Feature** domain and data layers.
3. Finalize the `DiscoveryFeedScreen` with live data from the `GetSkillsUseCase`.
