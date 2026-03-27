import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:trading_discipline/core/utils/app_constants.dart';
import 'package:trading_discipline/data/app_models.dart';
import 'package:trading_discipline/data/converters.dart';

part 'app_database.g.dart';

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final file = await resolveDatabaseFile();
    return NativeDatabase.createInBackground(file);
  });
}

Future<File> resolveDatabaseFile() async {
  final directory = await getApplicationSupportDirectory();
  return File(p.join(directory.path, 'trading_discipline.sqlite'));
}

class AppSettings extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();

  BoolColumn get onboardingCompleted =>
      boolean().withDefault(const Constant(false))();

  IntColumn get reminderHour => integer().nullable()();

  IntColumn get reminderMinute => integer().nullable()();

  BoolColumn get notificationsEnabled =>
      boolean().withDefault(const Constant(false))();

  IntColumn get cooldownMinutes =>
      integer().withDefault(const Constant(defaultCooldownMinutes))();

  DateTimeColumn get lastBackupAt => dateTime().nullable()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class GateSessions extends Table {
  TextColumn get id => text()();

  DateTimeColumn get timestamp => dateTime()();

  TextColumn get checksJson =>
      text().map(const BoolMapConverter()).withDefault(const Constant('{}'))();

  BoolColumn get passed => boolean()();

  BoolColumn get proceededToTrade => boolean().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class FomoResetSessions extends Table {
  TextColumn get id => text()();

  DateTimeColumn get timestamp => dateTime()();

  IntColumn get durationSeconds => integer()();

  TextColumn get answers =>
      text().map(const StringListConverter()).withDefault(const Constant('[]'))();

  BoolColumn get cooldownCompleted => boolean()();

  BoolColumn get tradedAfter => boolean().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class EmotionLogs extends Table {
  TextColumn get id => text()();

  DateTimeColumn get timestamp => dateTime()();

  IntColumn get emotion => intEnum<EmotionType>()();

  IntColumn get triggerTag => intEnum<TriggerTag>()();

  TextColumn get triggerNote => text().nullable()();

  BoolColumn get didTrade => boolean()();

  IntColumn get regretRating => integer().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class ResetDrafts extends Table {
  TextColumn get id => text()();

  IntColumn get stage => intEnum<ResetStage>()();

  DateTimeColumn get stageStartedAt => dateTime()();

  IntColumn get stageDurationSeconds => integer()();

  TextColumn get answers =>
      text().map(const StringListConverter()).withDefault(const Constant('[]'))();

  IntColumn get currentQuestionIndex => integer().withDefault(const Constant(0))();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class FollowUpPrompts extends Table {
  TextColumn get id => text()();

  IntColumn get kind => intEnum<FollowUpKind>()();

  TextColumn get sessionId => text()();

  DateTimeColumn get dueAt => dateTime()();

  DateTimeColumn get expiresAt => dateTime()();

  BoolColumn get answer => boolean().nullable()();

  DateTimeColumn get answeredAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    AppSettings,
    GateSessions,
    FomoResetSessions,
    EmotionLogs,
    ResetDrafts,
    FollowUpPrompts,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  AppDatabase.test(super.executor);

  @override
  int get schemaVersion => 1;

  Future<void> ensureDefaults() async {
    final settings = await select(appSettings).getSingleOrNull();
    if (settings == null) {
      await into(appSettings).insert(AppSettingsCompanion.insert());
    }
  }
}
