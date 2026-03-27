import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:trading_discipline/data/app_database.dart';
import 'package:trading_discipline/data/daily_stats.dart';
import 'package:trading_discipline/services/backup_service.dart';
import 'package:trading_discipline/services/data_management_service.dart';
import 'package:trading_discipline/services/emotion_log_service.dart';
import 'package:trading_discipline/services/follow_up_service.dart';
import 'package:trading_discipline/services/fomo_reset_service.dart';
import 'package:trading_discipline/services/gate_service.dart';
import 'package:trading_discipline/services/notification_service.dart';
import 'package:trading_discipline/services/settings_service.dart';
import 'package:trading_discipline/services/stats_service.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});

final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService();
});

final followUpServiceProvider = Provider<FollowUpService>((ref) {
  return FollowUpService(
    ref.watch(databaseProvider),
    ref.watch(notificationServiceProvider),
  );
});

final gateServiceProvider = Provider<GateService>((ref) {
  return GateService(
    ref.watch(databaseProvider),
    ref.watch(followUpServiceProvider),
  );
});

final emotionLogServiceProvider = Provider<EmotionLogService>((ref) {
  return EmotionLogService(ref.watch(databaseProvider));
});

final fomoResetServiceProvider = Provider<FomoResetService>((ref) {
  return FomoResetService(ref.watch(databaseProvider));
});

final settingsServiceProvider = Provider<SettingsService>((ref) {
  return SettingsService(
    ref.watch(databaseProvider),
    ref.watch(notificationServiceProvider),
  );
});

final backupServiceProvider = Provider<BackupService>((ref) {
  return BackupService(ref.watch(databaseProvider));
});

final dataManagementServiceProvider = Provider<DataManagementService>((ref) {
  return DataManagementService(
    ref.watch(databaseProvider),
    ref.watch(notificationServiceProvider),
  );
});

final statsServiceProvider = Provider<StatsService>((ref) {
  return StatsService(ref.watch(databaseProvider));
});

final bootstrapProvider = FutureProvider<void>((ref) async {
  final database = ref.read(databaseProvider);
  await database.ensureDefaults();
  await ref.read(notificationServiceProvider).initialize();
  await ref.read(backupServiceProvider).runIfNeeded();
});

final appSettingsProvider = StreamProvider<AppSetting>((ref) {
  ref.watch(bootstrapProvider);
  return ref.read(settingsServiceProvider).watchSettings();
});

final dailyStatsProvider = StreamProvider<DailyStats>((ref) {
  ref.watch(bootstrapProvider);
  return ref.read(statsServiceProvider).watchToday();
});

final weeklyDataPointsProvider = StreamProvider<int>((ref) {
  ref.watch(bootstrapProvider);
  return ref.read(statsServiceProvider).watchWeeklyDataPoints();
});

final recentGateSessionsProvider = StreamProvider<List<GateSession>>((ref) {
  ref.watch(bootstrapProvider);
  return ref.read(gateServiceProvider).watchRecentSessions();
});

final recentEmotionLogsProvider = StreamProvider<List<EmotionLog>>((ref) {
  ref.watch(bootstrapProvider);
  return ref.read(emotionLogServiceProvider).watchRecentLogs();
});

final dueFollowUpProvider = StreamProvider<FollowUpPrompt?>((ref) {
  ref.watch(bootstrapProvider);
  return ref.read(followUpServiceProvider).watchNextDuePrompt();
});
