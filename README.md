# Trading Discipline Companion

Vietnamese-first CBT companion for traders who need fast behavioral intervention before impulsive decisions.

Trading Discipline Companion is a local-first Flutter app focused on FOMO, revenge trading, panic selling, and post-trade reflection. The current product scope is psychology and discipline support, not analytics, broker connectivity, or trading advice.

Release readiness notes live in [docs/release-readiness/phase-1-checklist.md](docs/release-readiness/phase-1-checklist.md).

## Getting Started

Clone the repo, install Flutter for mobile development, and fetch dependencies before opening a simulator or device.

The app is currently optimized for Vietnamese-first validation. User-facing copy is maintained in `lib/l10n/app_vi.arb`, and English localization is intentionally deferred until after behavioral validation.

The codebase is already beyond scaffold stage. It includes onboarding, pre-trade gate, FOMO reset, emotion logging, daily stats, settings, local notifications, Drift persistence, JSON export, and local data deletion.

## Tech Stack

- Flutter for Android and iOS delivery, with desktop targets still present in the scaffolded project.
- Riverpod for dependency wiring, app bootstrap, streams, and feature state.
- Drift + SQLite for local-first persistence and interruption recovery.
- flutter_local_notifications + timezone for reminders and quiet-hours-aware follow-ups.
- Lottie and google_fonts for motion and presentation.
- share_plus for local JSON export.

Phase 2 planning includes Supabase and RevenueCat, but neither is wired into the current implementation.

## Architecture

The app follows a lightweight three-layer flow: screens and widgets -> Riverpod providers/controllers -> services backed by Drift.

`lib/app/app.dart` boots the app and switches between onboarding and the main shell after the bootstrap providers finish database initialization, notification setup, and backup checks.

Feature logic stays close to the behavior being protected:

- `lib/features/gate/` handles the pre-trade checklist and follow-up prompts.
- `lib/features/reset/` owns the breathing flow, question sequence, cooldown, and pause/resume restoration.
- `lib/features/log/` captures emotions, trigger tags, and optional regret data.
- `lib/features/stats/` and the home screen surface daily discipline signals from SQL aggregation instead of stored summary tables.

Persistence is defined in `lib/data/app_database.dart`. Notifications, export, backup, and settings logic stay in services so widgets remain thin and testable.

## Development Commands

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
flutter test integration_test/
```

When multiple runtimes are connected, pass an explicit device target for integration tests, for example `flutter test -d macos integration_test/`.

## Current Roadmap

Phase 1 focuses on validation and hardening of the shipped behavioral loop: stronger automated coverage, platform metadata cleanup, and release-readiness documentation.

Phase 2 turns local history into discipline intelligence inside the Patterns surface without adding backend complexity.

Phase 3 introduces cloud sync and production observability while preserving offline-first behavior.

Phase 4 prepares premium launch readiness, monetization boundaries, and store-facing release operations.
