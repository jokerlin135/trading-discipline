import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:trading_discipline/core/utils/app_constants.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  NotificationService();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) {
      return;
    }

    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iOS = DarwinInitializationSettings();
    const macOS = DarwinInitializationSettings();
    const linux = LinuxInitializationSettings(defaultActionName: 'Open');
    const windows = WindowsInitializationSettings(
      appName: 'Trading Discipline',
      appUserModelId: 'com.example.trading_discipline',
      guid: '9fbc0f1e-4a11-4a11-b66f-12ecfd12db89',
    );

    await _plugin.initialize(
      settings: const InitializationSettings(
        android: android,
        iOS: iOS,
        macOS: macOS,
        linux: linux,
        windows: windows,
      ),
    );

    tz.initializeTimeZones();
    try {
      final timezoneInfo = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(timezoneInfo.identifier));
    } catch (_) {
      tz.setLocalLocation(tz.getLocation('Asia/Ho_Chi_Minh'));
    }

    _initialized = true;
  }

  Future<bool> requestPermissions() async {
    await initialize();

    final androidImplementation = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    final iOSImplementation = _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();

    final androidGranted =
        await androidImplementation?.requestNotificationsPermission() ?? true;
    final iOSGranted =
        await iOSImplementation?.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        ) ??
        true;

    return androidGranted && iOSGranted;
  }

  Future<void> scheduleDailyReminder({
    required int hour,
    required int minute,
    required String title,
    required String body,
  }) async {
    await initialize();
    if (!isAllowedReminderTime(hour, minute)) {
      return;
    }
    await _plugin.zonedSchedule(
      id: dailyReminderNotificationId,
      title: title,
      body: body,
      scheduledDate: _nextInstance(hour, minute),
      notificationDetails: _details(),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  Future<void> cancelDailyReminder() async {
    await initialize();
    await _plugin.cancel(id: dailyReminderNotificationId);
  }

  Future<void> scheduleFollowUpReminder({
    required int notificationId,
    required DateTime scheduledAt,
    required String title,
    required String body,
  }) async {
    await initialize();
    final normalized = normalizeToAllowedDateTime(scheduledAt);
    await _plugin.zonedSchedule(
      id: notificationId,
      title: title,
      body: body,
      scheduledDate: tz.TZDateTime.from(normalized, tz.local),
      notificationDetails: _details(),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

  Future<void> cancel(int notificationId) async {
    await initialize();
    await _plugin.cancel(id: notificationId);
  }

  Future<void> cancelAll() async {
    await initialize();
    await _plugin.cancelAll();
  }

  bool isAllowedReminderTime(int hour, int minute) {
    return !_isQuietHours(DateTime(2026, 1, 1, hour, minute));
  }

  DateTime normalizeToAllowedDateTime(DateTime value) {
    if (!_isQuietHours(value)) {
      return value;
    }

    if (value.hour >= quietHoursStart) {
      final nextDay = value.add(const Duration(days: 1));
      return DateTime(nextDay.year, nextDay.month, nextDay.day, quietHoursEnd);
    }

    return DateTime(value.year, value.month, value.day, quietHoursEnd);
  }

  NotificationDetails _details() {
    return const NotificationDetails(
      android: AndroidNotificationDetails(
        'discipline_reminders',
        'Discipline reminders',
        channelDescription: 'Daily reminders and self-report prompts',
        importance: Importance.high,
        priority: Priority.high,
      ),
      iOS: DarwinNotificationDetails(),
    );
  }

  tz.TZDateTime _nextInstance(int hour, int minute) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );

    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }

    return scheduled;
  }

  bool _isQuietHours(DateTime value) {
    return value.hour >= quietHoursStart || value.hour < quietHoursEnd;
  }
}
