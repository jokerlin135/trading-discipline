import 'package:drift/drift.dart';
import 'package:trading_discipline/data/app_database.dart';
import 'package:trading_discipline/data/app_models.dart';
import 'package:uuid/uuid.dart';

class FomoResetService {
  FomoResetService(this._database);

  final AppDatabase _database;
  final Uuid _uuid = const Uuid();

  String createSessionId() => _uuid.v4();

  Future<ResetDraft?> loadDraft() {
    final query =
        _database.select(_database.resetDrafts)
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.updatedAt)])
          ..limit(1);

    return query.getSingleOrNull();
  }

  Future<void> saveDraft({
    required String id,
    required ResetStage stage,
    required DateTime stageStartedAt,
    required int stageDurationSeconds,
    required List<String> answers,
    required int currentQuestionIndex,
  }) {
    return _database.into(_database.resetDrafts).insertOnConflictUpdate(
      ResetDraftsCompanion.insert(
        id: id,
        stage: stage,
        stageStartedAt: stageStartedAt,
        stageDurationSeconds: stageDurationSeconds,
        answers: Value(answers),
        currentQuestionIndex: Value(currentQuestionIndex),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> clearDraft(String id) {
    return (_database.delete(
      _database.resetDrafts,
    )..where((tbl) => tbl.id.equals(id))).go();
  }

  Future<void> completeReset({
    required String id,
    required List<String> answers,
    required int durationSeconds,
    required bool cooldownCompleted,
  }) async {
    await _database.into(_database.fomoResetSessions).insert(
      FomoResetSessionsCompanion.insert(
        id: id,
        timestamp: DateTime.now(),
        durationSeconds: durationSeconds,
        answers: Value(answers),
        cooldownCompleted: cooldownCompleted,
      ),
    );

    await clearDraft(id);
  }
}
