import 'dart:async';

import 'package:drift/drift.dart';
import 'package:trading_discipline/data/app_database.dart';
import 'package:trading_discipline/data/app_models.dart';
import 'package:trading_discipline/data/daily_stats.dart';

class StatsService {
  StatsService(this._database);

  final AppDatabase _database;

  Stream<DailyStats> watchToday() {
    return Stream.multi((controller) {
      Future<void> emit() async {
        controller.add(await loadTodayStats());
      }

      final subscriptions = <StreamSubscription<dynamic>>[
        _database.select(_database.gateSessions).watch().listen((_) => emit()),
        _database
            .select(_database.fomoResetSessions)
            .watch()
            .listen((_) => emit()),
        _database.select(_database.emotionLogs).watch().listen((_) => emit()),
        _database
            .select(_database.followUpPrompts)
            .watch()
            .listen((_) => emit()),
      ];

      emit();

      controller.onCancel = () async {
        for (final subscription in subscriptions) {
          await subscription.cancel();
        }
      };
    });
  }

  Stream<int> watchWeeklyDataPoints() {
    return Stream.multi((controller) {
      Future<void> emit() async {
        controller.add(await loadWeeklyDataPoints());
      }

      final subscriptions = <StreamSubscription<dynamic>>[
        _database.select(_database.gateSessions).watch().listen((_) => emit()),
        _database
            .select(_database.fomoResetSessions)
            .watch()
            .listen((_) => emit()),
        _database.select(_database.emotionLogs).watch().listen((_) => emit()),
      ];

      emit();

      controller.onCancel = () async {
        for (final subscription in subscriptions) {
          await subscription.cancel();
        }
      };
    });
  }

  Future<DailyStats> loadTodayStats() async {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day);
    final end = start.add(const Duration(days: 1));

    final gatesAttempted = await _count(
      'SELECT COUNT(*) AS value FROM gate_sessions WHERE timestamp >= ? AND timestamp < ?',
      [Variable.withDateTime(start), Variable.withDateTime(end)],
    );
    final gatesPassed = await _count(
      'SELECT COUNT(*) AS value FROM gate_sessions WHERE timestamp >= ? AND timestamp < ? AND passed = 1',
      [Variable.withDateTime(start), Variable.withDateTime(end)],
    );
    final fomoResets = await _count(
      'SELECT COUNT(*) AS value FROM fomo_reset_sessions WHERE timestamp >= ? AND timestamp < ?',
      [Variable.withDateTime(start), Variable.withDateTime(end)],
    );
    final tradesAfterReset = await _count(
      'SELECT COUNT(*) AS value FROM fomo_reset_sessions WHERE timestamp >= ? AND timestamp < ? AND traded_after = 1',
      [Variable.withDateTime(start), Variable.withDateTime(end)],
    );
    final impulsiveTrades = await _count(
      '''
      SELECT
        (
          SELECT COUNT(*) FROM gate_sessions
          WHERE timestamp >= ? AND timestamp < ? AND passed = 0 AND proceeded_to_trade = 1
        ) +
        (
          SELECT COUNT(*) FROM fomo_reset_sessions
          WHERE timestamp >= ? AND timestamp < ? AND cooldown_completed = 0 AND traded_after = 1
        ) AS value
      ''',
      [
        Variable.withDateTime(start),
        Variable.withDateTime(end),
        Variable.withDateTime(start),
        Variable.withDateTime(end),
      ],
    );

    final topEmotion = await _topEmotion(start, end);
    final topTrigger = await _topTrigger(start, end);
    final disciplineStreak = await _disciplineStreak();

    return DailyStats(
      date: start,
      gatesAttempted: gatesAttempted,
      gatesPassed: gatesPassed,
      fomoResets: fomoResets,
      tradesAfterReset: tradesAfterReset,
      impulsiveTrades: impulsiveTrades,
      disciplineStreak: disciplineStreak,
      topEmotion: topEmotion,
      topTrigger: topTrigger,
    );
  }

  Future<int> loadWeeklyDataPoints() async {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day).subtract(
      const Duration(days: 6),
    );
    final end = DateTime(now.year, now.month, now.day).add(
      const Duration(days: 1),
    );

    final gateCount = await _count(
      'SELECT COUNT(*) AS value FROM gate_sessions WHERE timestamp >= ? AND timestamp < ?',
      [Variable.withDateTime(start), Variable.withDateTime(end)],
    );
    final resetCount = await _count(
      'SELECT COUNT(*) AS value FROM fomo_reset_sessions WHERE timestamp >= ? AND timestamp < ?',
      [Variable.withDateTime(start), Variable.withDateTime(end)],
    );
    final emotionCount = await _count(
      'SELECT COUNT(*) AS value FROM emotion_logs WHERE timestamp >= ? AND timestamp < ?',
      [Variable.withDateTime(start), Variable.withDateTime(end)],
    );

    return gateCount + resetCount + emotionCount;
  }

  Future<int> _count(String sql, List<Variable<Object>> variables) async {
    final row = await _database.customSelect(sql, variables: variables).getSingle();
    return row.read<int>('value');
  }

  Future<EmotionType?> _topEmotion(DateTime start, DateTime end) async {
    final row = await _database.customSelect(
      '''
      SELECT emotion, COUNT(*) AS value
      FROM emotion_logs
      WHERE timestamp >= ? AND timestamp < ?
      GROUP BY emotion
      ORDER BY value DESC, emotion ASC
      LIMIT 1
      ''',
      variables: [Variable.withDateTime(start), Variable.withDateTime(end)],
    ).getSingleOrNull();

    if (row == null) {
      return null;
    }

    return EmotionType.values[row.read<int>('emotion')];
  }

  Future<TriggerTag?> _topTrigger(DateTime start, DateTime end) async {
    final row = await _database.customSelect(
      '''
      SELECT trigger_tag, COUNT(*) AS value
      FROM emotion_logs
      WHERE timestamp >= ? AND timestamp < ?
      GROUP BY trigger_tag
      ORDER BY value DESC, trigger_tag ASC
      LIMIT 1
      ''',
      variables: [Variable.withDateTime(start), Variable.withDateTime(end)],
    ).getSingleOrNull();

    if (row == null) {
      return null;
    }

    return TriggerTag.values[row.read<int>('trigger_tag')];
  }

  Future<int> _disciplineStreak() async {
    final today = DateTime.now();
    final normalizedToday = DateTime(today.year, today.month, today.day);
    final rows = await _database.customSelect(
      '''
      SELECT DISTINCT date(timestamp) AS day
      FROM gate_sessions
      WHERE passed = 0 AND proceeded_to_trade = 1
      UNION
      SELECT DISTINCT date(timestamp) AS day
      FROM fomo_reset_sessions
      WHERE cooldown_completed = 0 AND traded_after = 1
      ''',
    ).get();

    final impulsiveDays =
        rows
            .map((row) => DateTime.parse(row.read<String>('day')))
            .map((day) => DateTime(day.year, day.month, day.day))
            .toSet();

    var streak = 0;
    var cursor = normalizedToday;
    while (!impulsiveDays.contains(cursor)) {
      streak += 1;
      cursor = cursor.subtract(const Duration(days: 1));
      if (streak > 365) {
        break;
      }
    }

    return streak;
  }
}
