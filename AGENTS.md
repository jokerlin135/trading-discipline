# Trading Discipline Companion

Vietnamese-first CBT-for-traders mobile app. Helps crypto traders manage FOMO, revenge trading, and panic selling through behavioral intervention at the moment of decision.

## Tech Stack

- **Framework:** Flutter (iOS + Android)
- **Database:** Drift/SQLite (local-first, offline-first)
- **State Management:** Riverpod
- **Analytics:** Firebase Crashlytics + Firebase Analytics
- **Notifications:** flutter_local_notifications
- **Animation:** Lottie (breathing timer)
- **Audio:** audioplayers (ambient sounds)
- **Phase 2:** Supabase (cloud sync) + RevenueCat (payments)

## Architecture

- 3-layer: Screens → Riverpod Providers → Services → Drift DB
- DailyStats computed via SQL aggregation (not stored table)
- Gate checks: `Map<String, bool>` (profile-customizable)
- Emotion: Dart enum + Drift intEnum converter
- Trigger: `trigger_tag` (enum) + `trigger_note` (String?, optional)
- Timer state persisted to Drift on app pause, restored on resume
- Auto-backup: Drift DB copied every 24h, 3 backups retained

## Testing

```bash
flutter test                    # Unit + widget tests
flutter test integration_test/  # E2E tests
```

## Localization

- Vietnamese-first. All user-facing strings in `lib/l10n/app_vi.arb`
- English i18n deferred to post-validation

## Key Decisions (from CEO + Eng Reviews)

- Positioning: CBT-for-traders (emotion processing), not analytics (Lock In competitor differentiation)
- Cooldown: 1-min default, configurable up to 5 min
- Widget: Deferred to Phase 2
- Notifications: Generic titles on lock screen (privacy)
- Patterns tab empty state: Encouragement + progress bar
