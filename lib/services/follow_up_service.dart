import 'dart:async';

import 'package:drift/drift.dart';
import 'package:trading_discipline/core/utils/app_constants.dart';
import 'package:trading_discipline/data/app_database.dart';
import 'package:trading_discipline/data/app_models.dart';
import 'package:trading_discipline/services/notification_service.dart';
import 'package:uuid/uuid.dart';

class FollowUpService {
  FollowUpService(this._database, this._notificationService);

  final AppDatabase _database;
  final NotificationService _notificationService;
  final Uuid _uuid = const Uuid();

  Future<void> createPrompt({
    required FollowUpKind kind,
    required String sessionId,
    required String title,
    required String body,
  }) async {
    final id = _uuid.v4();
    final rawDueAt = DateTime.now().add(const Duration(minutes: 5));
    final dueAt = _notificationService.normalizeToAllowedDateTime(rawDueAt);
    final expiresAt = dueAt.add(const Duration(hours: 1));

    await _database.into(_database.followUpPrompts).insert(
      FollowUpPromptsCompanion.insert(
        id: id,
        kind: kind,
        sessionId: sessionId,
        dueAt: dueAt,
        expiresAt: expiresAt,
      ),
    );

    await _notificationService.scheduleFollowUpReminder(
      notificationId: _notificationId(id),
      scheduledAt: dueAt,
      title: title,
      body: body,
    );
  }

  Stream<FollowUpPrompt?> watchNextDuePrompt() async* {
    yield await loadNextDuePrompt();
    yield* Stream.periodic(
      const Duration(seconds: 20),
    ).asyncMap((_) => loadNextDuePrompt());
  }

  Future<FollowUpPrompt?> loadNextDuePrompt() async {
    final now = DateTime.now();
    final query =
        _database.select(_database.followUpPrompts)
          ..where((tbl) => tbl.answer.isNull())
          ..where((tbl) => tbl.dueAt.isSmallerOrEqualValue(now))
          ..where((tbl) => tbl.expiresAt.isBiggerOrEqualValue(now))
          ..orderBy([(tbl) => OrderingTerm.asc(tbl.dueAt)])
          ..limit(1);

    return query.getSingleOrNull();
  }

  Future<void> answerPrompt(FollowUpPrompt prompt, bool answer) async {
    await _database.transaction(() async {
      await (_database.update(
        _database.followUpPrompts,
      )..where((tbl) => tbl.id.equals(prompt.id))).write(
        FollowUpPromptsCompanion(
          answer: Value(answer),
          answeredAt: Value(DateTime.now()),
        ),
      );

      switch (prompt.kind) {
        case FollowUpKind.gate:
          await (_database.update(
            _database.gateSessions,
          )..where((tbl) => tbl.id.equals(prompt.sessionId))).write(
            GateSessionsCompanion(proceededToTrade: Value(answer)),
          );
        case FollowUpKind.reset:
          await (_database.update(
            _database.fomoResetSessions,
          )..where((tbl) => tbl.id.equals(prompt.sessionId))).write(
            FomoResetSessionsCompanion(tradedAfter: Value(answer)),
          );
      }
    });

    await _notificationService.cancel(_notificationId(prompt.id));
  }

  int _notificationId(String promptId) =>
      followUpNotificationBaseId + promptId.hashCode.abs() % 100000;
}
