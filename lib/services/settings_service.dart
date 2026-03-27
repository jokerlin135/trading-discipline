import 'package:drift/drift.dart';
import 'package:trading_discipline/data/app_database.dart';
import 'package:trading_discipline/services/notification_service.dart';

class SettingsService {
  SettingsService(this._database, this._notificationService);

  final AppDatabase _database;
  final NotificationService _notificationService;

  Stream<AppSetting> watchSettings() async* {
    await _database.ensureDefaults();
    yield* (_database.select(
      _database.appSettings,
    )..where((tbl) => tbl.id.equals(1))).watchSingle();
  }

  Future<AppSetting> getSettings() async {
    await _database.ensureDefaults();
    return (_database.select(
      _database.appSettings,
    )..where((tbl) => tbl.id.equals(1))).getSingle();
  }

  Future<void> completeOnboarding({
    required int reminderHour,
    required int reminderMinute,
    required bool notificationsEnabled,
    required String reminderTitle,
    required String reminderBody,
  }) async {
    final reminderAllowed = _notificationService.isAllowedReminderTime(
      reminderHour,
      reminderMinute,
    );
    await (_database.update(
      _database.appSettings,
    )..where((tbl) => tbl.id.equals(1))).write(
      AppSettingsCompanion(
        onboardingCompleted: const Value(true),
        reminderHour: Value(reminderHour),
        reminderMinute: Value(reminderMinute),
        notificationsEnabled: Value(notificationsEnabled && reminderAllowed),
        updatedAt: Value(DateTime.now()),
      ),
    );

    if (notificationsEnabled && reminderAllowed) {
      await _notificationService.scheduleDailyReminder(
        hour: reminderHour,
        minute: reminderMinute,
        title: reminderTitle,
        body: reminderBody,
      );
    } else {
      await _notificationService.cancelDailyReminder();
    }
  }

  Future<void> updateReminder({
    required int reminderHour,
    required int reminderMinute,
    required bool notificationsEnabled,
    required String reminderTitle,
    required String reminderBody,
  }) async {
    final reminderAllowed = _notificationService.isAllowedReminderTime(
      reminderHour,
      reminderMinute,
    );
    await (_database.update(
      _database.appSettings,
    )..where((tbl) => tbl.id.equals(1))).write(
      AppSettingsCompanion(
        reminderHour: Value(reminderHour),
        reminderMinute: Value(reminderMinute),
        notificationsEnabled: Value(notificationsEnabled && reminderAllowed),
        updatedAt: Value(DateTime.now()),
      ),
    );

    if (notificationsEnabled && reminderAllowed) {
      await _notificationService.scheduleDailyReminder(
        hour: reminderHour,
        minute: reminderMinute,
        title: reminderTitle,
        body: reminderBody,
      );
    } else {
      await _notificationService.cancelDailyReminder();
    }
  }

  Future<void> updateNotificationsEnabled({
    required bool enabled,
    required String reminderTitle,
    required String reminderBody,
  }) async {
    final settings = await getSettings();

    await (_database.update(
      _database.appSettings,
    )..where((tbl) => tbl.id.equals(1))).write(
      AppSettingsCompanion(
        notificationsEnabled: Value(enabled),
        updatedAt: Value(DateTime.now()),
      ),
    );

    if (enabled &&
        settings.reminderHour != null &&
        settings.reminderMinute != null) {
      await _notificationService.scheduleDailyReminder(
        hour: settings.reminderHour!,
        minute: settings.reminderMinute!,
        title: reminderTitle,
        body: reminderBody,
      );
    } else {
      await _notificationService.cancelDailyReminder();
    }
  }

  Future<void> updateCooldownMinutes(int minutes) {
    return (_database.update(
      _database.appSettings,
    )..where((tbl) => tbl.id.equals(1))).write(
      AppSettingsCompanion(
        cooldownMinutes: Value(minutes),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }
}
