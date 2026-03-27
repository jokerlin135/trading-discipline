# Phase 1 Release Readiness Checklist

## Automated Gates

- `flutter analyze`
- `flutter test`
- `flutter test integration_test/`
- `flutter test integration_test/critical_flows_test.dart`
- `flutter test test/features/reset/reset_controller_test.dart`
- `flutter test test/services/notification_service_test.dart`
- `rg "POST_NOTIFICATIONS|Trading Discipline Companion" android/app/src/main/AndroidManifest.xml ios/Runner/Info.plist`

## Manual Device Checks

- Complete onboarding in Vietnamese, enable notifications, and confirm the app lands in the main shell without crashes.
- Open Pre-Trade Gate, verify all five checks must be completed before unlock, then confirm the outcome prompt returns to home correctly.
- Start FOMO Reset, background the app during breathing or cooldown, reopen it, and verify the flow restores gracefully instead of silently resetting.
- Export JSON from Settings and confirm the generated file contains local data that can be shared.
- Run delete-all-data from Settings and confirm the app returns to a clean first-run state after reset.
- Confirm the Patterns tab empty state still shows encouragement and progress instead of a broken or blank screen.

## Notification Checks

- On Android 13+ and iOS, allow notification permissions and verify the app remains stable after the OS prompt returns control.
- Verify reminder times inside quiet hours are rejected in onboarding and settings.
- Verify a follow-up scheduled during quiet hours is normalized to the next allowed time instead of firing immediately.
- Confirm lock-screen notification copy stays generic and does not expose sensitive trading details.

## Accessibility Checks

- Enable reduced motion and confirm the reset orb falls back to the low-motion version while the flow remains usable.
- Verify text remains readable on small mobile screens and no CTA is clipped in onboarding, home, gate, reset, or settings.
- Confirm tap targets for gate checks, reminder toggles, export, and delete actions remain easy to activate on phone devices.

## Data Safety Checks

- Confirm Drift data survives normal app restarts and resume flows without corruption.
- Verify backup retention still keeps only the most recent three snapshots.
- Confirm export works before deletion so a user can recover their history if needed.
- Verify delete-all-data clears settings, intervention sessions, logs, prompts, and drafts instead of leaving partial state behind.

## Release Blockers

- Any failure in `flutter analyze`, `flutter test`, or `flutter test integration_test/`.
- Notification permissions missing on Android or product naming still showing scaffold defaults on Android or iOS.
- Reset resume flow loses stage progress after background and foreground on a real device.
- Export JSON or delete-all-data leaves the app in inconsistent state.
- Quiet-hours policy allows reminders between 23:00 and 07:00.
