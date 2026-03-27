import 'package:drift/drift.dart';
import 'package:trading_discipline/data/app_database.dart';
import 'package:trading_discipline/data/app_models.dart';
import 'package:trading_discipline/services/follow_up_service.dart';
import 'package:uuid/uuid.dart';

class GateService {
  GateService(this._database, this._followUpService);

  final AppDatabase _database;
  final FollowUpService _followUpService;
  final Uuid _uuid = const Uuid();

  Future<void> recordSession({
    required Map<String, bool> checks,
    required bool passed,
    required String reminderTitle,
    required String reminderBody,
  }) async {
    final id = _uuid.v4();

    await _database.into(_database.gateSessions).insert(
      GateSessionsCompanion.insert(
        id: id,
        timestamp: DateTime.now(),
        checksJson: Value(checks),
        passed: passed,
      ),
    );

    await _followUpService.createPrompt(
      kind: FollowUpKind.gate,
      sessionId: id,
      title: reminderTitle,
      body: reminderBody,
    );
  }

  Stream<List<GateSession>> watchRecentSessions() {
    final query =
        _database.select(_database.gateSessions)
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.timestamp)])
          ..limit(5);

    return query.watch();
  }
}
