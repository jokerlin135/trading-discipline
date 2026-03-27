import 'package:drift/drift.dart';
import 'package:trading_discipline/data/app_database.dart';
import 'package:trading_discipline/data/app_models.dart';
import 'package:uuid/uuid.dart';

class EmotionLogService {
  EmotionLogService(this._database);

  final AppDatabase _database;
  final Uuid _uuid = const Uuid();

  Future<void> logEmotion({
    required EmotionType emotion,
    required TriggerTag triggerTag,
    required bool didTrade,
    String? triggerNote,
    int? regretRating,
  }) {
    return _database.into(_database.emotionLogs).insert(
      EmotionLogsCompanion.insert(
        id: _uuid.v4(),
        timestamp: DateTime.now(),
        emotion: emotion,
        triggerTag: triggerTag,
        didTrade: didTrade,
        triggerNote: Value(triggerNote),
        regretRating: Value(regretRating),
      ),
    );
  }

  Stream<List<EmotionLog>> watchRecentLogs() {
    final query =
        _database.select(_database.emotionLogs)
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.timestamp)])
          ..limit(8);

    return query.watch();
  }
}
