import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:trading_discipline/data/app_database.dart';
import 'package:trading_discipline/services/notification_service.dart';

class DataManagementService {
  DataManagementService(this._database, this._notificationService);

  final AppDatabase _database;
  final NotificationService _notificationService;

  Future<File> exportJson() async {
    await _database.ensureDefaults();
    final settings = await (_database.select(_database.appSettings)).getSingle();
    final gateSessions = await (_database.select(_database.gateSessions)).get();
    final resetSessions =
        await (_database.select(_database.fomoResetSessions)).get();
    final emotionLogs = await (_database.select(_database.emotionLogs)).get();
    final drafts = await (_database.select(_database.resetDrafts)).get();
    final followUps = await (_database.select(_database.followUpPrompts)).get();

    final payload = <String, Object?>{
      'exported_at': DateTime.now().toIso8601String(),
      'settings': {
        'onboarding_completed': settings.onboardingCompleted,
        'reminder_hour': settings.reminderHour,
        'reminder_minute': settings.reminderMinute,
        'notifications_enabled': settings.notificationsEnabled,
        'cooldown_minutes': settings.cooldownMinutes,
        'last_backup_at': settings.lastBackupAt?.toIso8601String(),
      },
      'gate_sessions':
          gateSessions
              .map(
                (item) => {
                  'id': item.id,
                  'timestamp': item.timestamp.toIso8601String(),
                  'checks': item.checksJson,
                  'passed': item.passed,
                  'proceeded_to_trade': item.proceededToTrade,
                },
              )
              .toList(),
      'fomo_reset_sessions':
          resetSessions
              .map(
                (item) => {
                  'id': item.id,
                  'timestamp': item.timestamp.toIso8601String(),
                  'duration_seconds': item.durationSeconds,
                  'answers': item.answers,
                  'cooldown_completed': item.cooldownCompleted,
                  'traded_after': item.tradedAfter,
                },
              )
              .toList(),
      'emotion_logs':
          emotionLogs
              .map(
                (item) => {
                  'id': item.id,
                  'timestamp': item.timestamp.toIso8601String(),
                  'emotion': item.emotion.name,
                  'trigger_tag': item.triggerTag.name,
                  'trigger_note': item.triggerNote,
                  'did_trade': item.didTrade,
                  'regret_rating': item.regretRating,
                },
              )
              .toList(),
      'reset_drafts':
          drafts
              .map(
                (item) => {
                  'id': item.id,
                  'stage': item.stage.name,
                  'stage_started_at': item.stageStartedAt.toIso8601String(),
                  'stage_duration_seconds': item.stageDurationSeconds,
                  'answers': item.answers,
                  'current_question_index': item.currentQuestionIndex,
                },
              )
              .toList(),
      'follow_up_prompts':
          followUps
              .map(
                (item) => {
                  'id': item.id,
                  'kind': item.kind.name,
                  'session_id': item.sessionId,
                  'due_at': item.dueAt.toIso8601String(),
                  'expires_at': item.expiresAt.toIso8601String(),
                  'answer': item.answer,
                  'answered_at': item.answeredAt?.toIso8601String(),
                },
              )
              .toList(),
    };

    final directory = await getTemporaryDirectory();
    final safeTimestamp = DateTime.now().toIso8601String().replaceAll(':', '-');
    final file = File(
      p.join(directory.path, 'trading_discipline_export_$safeTimestamp.json'),
    );

    await file.writeAsString(
      const JsonEncoder.withIndent('  ').convert(payload),
    );
    return file;
  }

  Future<void> deleteAllLocalData() async {
    await _notificationService.cancelAll();

    await _database.transaction(() async {
      await _database.delete(_database.followUpPrompts).go();
      await _database.delete(_database.resetDrafts).go();
      await _database.delete(_database.emotionLogs).go();
      await _database.delete(_database.fomoResetSessions).go();
      await _database.delete(_database.gateSessions).go();
      await _database.delete(_database.appSettings).go();
    });

    final databaseFile = await resolveDatabaseFile();
    final backupDirectory = Directory(p.join(databaseFile.parent.path, 'backups'));
    if (await backupDirectory.exists()) {
      await backupDirectory.delete(recursive: true);
    }

    await _database.ensureDefaults();
  }
}
