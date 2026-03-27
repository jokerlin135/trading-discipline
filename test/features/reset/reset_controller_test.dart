import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trading_discipline/app/providers.dart';
import 'package:trading_discipline/core/utils/app_constants.dart';
import 'package:trading_discipline/data/app_database.dart';
import 'package:trading_discipline/data/app_models.dart';
import 'package:trading_discipline/services/fomo_reset_service.dart';

void main() {
  late AppDatabase database;

  setUp(() async {
    database = AppDatabase.test(NativeDatabase.memory());
    await database.ensureDefaults();
  });

  tearDown(() async {
    await database.close();
  });

  test('initialize without draft uses configured cooldown and creates session', () async {
    await _setCooldown(database, 3);
    final container = _createContainer(database);
    addTearDown(container.dispose);

    final notifier = container.read(resetControllerProvider.notifier);
    await notifier.initialize();

    final state = container.read(resetControllerProvider);
    expect(state.initialized, isTrue);
    expect(state.sessionId, isNotEmpty);
    expect(state.cooldownMinutes, 3);
    expect(state.remainingSeconds, defaultBreathingSeconds);
    expect(state.restoredFromDraft, isFalse);
  });

  test('breathing draft restore marks restoredFromDraft and keeps session', () async {
    final draftId = FomoResetService(database).createSessionId();
    await FomoResetService(database).saveDraft(
      id: draftId,
      stage: ResetStage.breathing,
      stageStartedAt: DateTime.now(),
      stageDurationSeconds: defaultBreathingSeconds,
      answers: const [],
      currentQuestionIndex: 0,
    );

    final container = _createContainer(database);
    addTearDown(container.dispose);

    final notifier = container.read(resetControllerProvider.notifier);
    await notifier.initialize();

    final state = container.read(resetControllerProvider);
    expect(state.sessionId, draftId);
    expect(state.stage, ResetStage.breathing);
    expect(state.restoredFromDraft, isTrue);
    expect(state.remainingSeconds, inInclusiveRange(1, defaultBreathingSeconds));
  });

  test('expired breathing draft advances into questions instead of stale timer', () async {
    await FomoResetService(database).saveDraft(
      id: 'expired-breathing',
      stage: ResetStage.breathing,
      stageStartedAt: DateTime.now().subtract(
        const Duration(seconds: defaultBreathingSeconds + 5),
      ),
      stageDurationSeconds: defaultBreathingSeconds,
      answers: const [],
      currentQuestionIndex: 0,
    );

    final container = _createContainer(database);
    addTearDown(container.dispose);

    await container.read(resetControllerProvider.notifier).initialize();
    final state = container.read(resetControllerProvider);

    expect(state.stage, ResetStage.questions);
    expect(state.remainingSeconds, 0);
    expect(state.isRunning, isFalse);
  });

  test('expired cooldown draft completes reset and persists finished session', () async {
    await FomoResetService(database).saveDraft(
      id: 'expired-cooldown',
      stage: ResetStage.cooldown,
      stageStartedAt: DateTime.now().subtract(const Duration(minutes: 2)),
      stageDurationSeconds: 60,
      answers: const ['a', 'b', 'c'],
      currentQuestionIndex: 2,
    );

    final container = _createContainer(database);
    addTearDown(container.dispose);

    await container.read(resetControllerProvider.notifier).initialize();
    final state = container.read(resetControllerProvider);
    final sessions = await database.select(database.fomoResetSessions).get();

    expect(state.isCompleted, isTrue);
    expect(state.remainingSeconds, 0);
    expect(state.restoredFromDraft, isFalse);
    expect(sessions, hasLength(1));
    expect(sessions.single.id, 'expired-cooldown');
    expect(sessions.single.cooldownCompleted, isTrue);
  });
}

ProviderContainer _createContainer(AppDatabase database) {
  final container = ProviderContainer(
    overrides: [databaseProvider.overrideWith((ref) => database)],
  );
  container.listen<FomoResetUiState>(
    resetControllerProvider,
    (previous, next) {},
    fireImmediately: true,
  );
  return container;
}

Future<void> _setCooldown(AppDatabase database, int minutes) async {
  await (database.update(
    database.appSettings,
  )..where((tbl) => tbl.id.equals(1))).write(
    AppSettingsCompanion(
      cooldownMinutes: Value(minutes),
      updatedAt: Value(DateTime.now()),
    ),
  );
}
