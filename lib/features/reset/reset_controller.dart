import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:trading_discipline/app/service_providers.dart';
import 'package:trading_discipline/core/utils/app_constants.dart';
import 'package:trading_discipline/data/app_models.dart';

class FomoResetUiState {
  const FomoResetUiState({
    required this.sessionId,
    required this.stage,
    required this.answers,
    required this.currentQuestionIndex,
    required this.remainingSeconds,
    required this.initialized,
    required this.isRunning,
    required this.isCompleted,
    required this.restoredFromDraft,
    required this.followUpQueued,
    required this.cooldownMinutes,
    required this.stageDurationSeconds,
    this.stageStartedAt,
  });

  factory FomoResetUiState.empty() {
    return const FomoResetUiState(
      sessionId: '',
      stage: ResetStage.breathing,
      answers: <String>[],
      currentQuestionIndex: 0,
      remainingSeconds: defaultBreathingSeconds,
      initialized: false,
      isRunning: false,
      isCompleted: false,
      restoredFromDraft: false,
      followUpQueued: false,
      cooldownMinutes: defaultCooldownMinutes,
      stageDurationSeconds: defaultBreathingSeconds,
    );
  }

  factory FomoResetUiState.initial({
    required String sessionId,
    required int cooldownMinutes,
  }) {
    return FomoResetUiState(
      sessionId: sessionId,
      stage: ResetStage.breathing,
      answers: const <String>[],
      currentQuestionIndex: 0,
      remainingSeconds: defaultBreathingSeconds,
      initialized: true,
      isRunning: false,
      isCompleted: false,
      restoredFromDraft: false,
      followUpQueued: false,
      cooldownMinutes: cooldownMinutes,
      stageDurationSeconds: defaultBreathingSeconds,
    );
  }

  final String sessionId;
  final ResetStage stage;
  final List<String> answers;
  final int currentQuestionIndex;
  final int remainingSeconds;
  final bool initialized;
  final bool isRunning;
  final bool isCompleted;
  final bool restoredFromDraft;
  final bool followUpQueued;
  final int cooldownMinutes;
  final int stageDurationSeconds;
  final DateTime? stageStartedAt;

  FomoResetUiState copyWith({
    String? sessionId,
    ResetStage? stage,
    List<String>? answers,
    int? currentQuestionIndex,
    int? remainingSeconds,
    bool? initialized,
    bool? isRunning,
    bool? isCompleted,
    bool? restoredFromDraft,
    bool? followUpQueued,
    int? cooldownMinutes,
    int? stageDurationSeconds,
    DateTime? stageStartedAt,
    bool clearStageStartedAt = false,
  }) {
    return FomoResetUiState(
      sessionId: sessionId ?? this.sessionId,
      stage: stage ?? this.stage,
      answers: answers ?? this.answers,
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      initialized: initialized ?? this.initialized,
      isRunning: isRunning ?? this.isRunning,
      isCompleted: isCompleted ?? this.isCompleted,
      restoredFromDraft: restoredFromDraft ?? this.restoredFromDraft,
      followUpQueued: followUpQueued ?? this.followUpQueued,
      cooldownMinutes: cooldownMinutes ?? this.cooldownMinutes,
      stageDurationSeconds: stageDurationSeconds ?? this.stageDurationSeconds,
      stageStartedAt:
          clearStageStartedAt ? null : stageStartedAt ?? this.stageStartedAt,
    );
  }
}

class FomoResetController extends Notifier<FomoResetUiState> {
  Timer? _ticker;

  @override
  FomoResetUiState build() {
    ref.onDispose(_stopTicker);
    return FomoResetUiState.empty();
  }

  Future<void> initialize({bool force = false}) async {
    if (state.initialized && !force) {
      return;
    }

    final settings = await ref.read(settingsServiceProvider).getSettings();
    final draft = await ref.read(fomoResetServiceProvider).loadDraft();

    if (draft == null) {
      state = FomoResetUiState.initial(
        sessionId: ref.read(fomoResetServiceProvider).createSessionId(),
        cooldownMinutes: settings.cooldownMinutes,
      );
      return;
    }

    state = FomoResetUiState(
      sessionId: draft.id,
      stage: draft.stage,
      answers: draft.answers,
      currentQuestionIndex: draft.currentQuestionIndex,
      remainingSeconds:
          draft.stage == ResetStage.questions
              ? 0
              : draft.stageDurationSeconds,
      initialized: true,
      isRunning: draft.stage != ResetStage.questions,
      isCompleted: false,
      restoredFromDraft: true,
      followUpQueued: false,
      cooldownMinutes: settings.cooldownMinutes,
      stageDurationSeconds: draft.stageDurationSeconds,
      stageStartedAt: draft.stageStartedAt,
    );

    await _syncWithClock();
  }

  Future<void> startBreathing() async {
    if (!state.initialized) {
      await initialize();
    }

    final startedAt = DateTime.now();
    state = state.copyWith(
      stage: ResetStage.breathing,
      remainingSeconds: defaultBreathingSeconds,
      isRunning: true,
      isCompleted: false,
      restoredFromDraft: false,
      followUpQueued: false,
      stageDurationSeconds: defaultBreathingSeconds,
      stageStartedAt: startedAt,
    );

    await _persist();
    _startTicker();
  }

  Future<void> submitAnswer(String answer) async {
    final trimmed = answer.trim();
    if (trimmed.isEmpty || state.stage != ResetStage.questions) {
      return;
    }

    final updatedAnswers = List<String>.from(state.answers);
    if (updatedAnswers.length > state.currentQuestionIndex) {
      updatedAnswers[state.currentQuestionIndex] = trimmed;
    } else {
      updatedAnswers.add(trimmed);
    }

    if (state.currentQuestionIndex >= defaultResetQuestionIds.length - 1) {
      await _startCooldown(updatedAnswers);
      return;
    }

    state = state.copyWith(
      answers: updatedAnswers,
      currentQuestionIndex: state.currentQuestionIndex + 1,
      restoredFromDraft: false,
    );
    await _persist();
  }

  Future<void> persistSnapshot() => _persist();

  Future<void> handleResume() => _syncWithClock();

  Future<void> resetFlow() async {
    await ref.read(fomoResetServiceProvider).clearDraft(state.sessionId);
    _stopTicker();
    final settings = await ref.read(settingsServiceProvider).getSettings();
    state = FomoResetUiState.initial(
      sessionId: ref.read(fomoResetServiceProvider).createSessionId(),
      cooldownMinutes: settings.cooldownMinutes,
    );
  }

  void markFollowUpQueued() {
    state = state.copyWith(followUpQueued: true);
  }

  Future<void> _startCooldown(List<String> answers) async {
    final cooldownSeconds = state.cooldownMinutes * 60;
    final startedAt = DateTime.now();

    state = state.copyWith(
      stage: ResetStage.cooldown,
      answers: answers,
      currentQuestionIndex: defaultResetQuestionIds.length - 1,
      remainingSeconds: cooldownSeconds,
      isRunning: true,
      restoredFromDraft: false,
      stageDurationSeconds: cooldownSeconds,
      stageStartedAt: startedAt,
    );

    await _persist();
    _startTicker();
  }

  Future<void> _persist() async {
    if (!state.initialized || state.isCompleted || state.sessionId.isEmpty) {
      return;
    }

    await ref.read(fomoResetServiceProvider).saveDraft(
      id: state.sessionId,
      stage: state.stage,
      stageStartedAt: state.stageStartedAt ?? DateTime.now(),
      stageDurationSeconds:
          state.stage == ResetStage.questions ? 0 : state.stageDurationSeconds,
      answers: state.answers,
      currentQuestionIndex: state.currentQuestionIndex,
    );
  }

  Future<void> _syncWithClock() async {
    if (!state.initialized || state.isCompleted) {
      return;
    }

    if (state.stage == ResetStage.questions || state.stageStartedAt == null) {
      _stopTicker();
      return;
    }

    final elapsed =
        DateTime.now().difference(state.stageStartedAt!).inSeconds;
    final remaining = state.stageDurationSeconds - elapsed;

    if (remaining > 0) {
      state = state.copyWith(remainingSeconds: remaining, isRunning: true);
      _startTicker();
      return;
    }

    if (state.stage == ResetStage.breathing) {
      _stopTicker();
      state = state.copyWith(
        stage: ResetStage.questions,
        remainingSeconds: 0,
        isRunning: false,
        stageDurationSeconds: 0,
        clearStageStartedAt: true,
      );
      await _persist();
      return;
    }

    if (state.stage == ResetStage.cooldown) {
      await _completeReset();
    }
  }

  Future<void> _completeReset() async {
    if (state.isCompleted) {
      return;
    }

    _stopTicker();
    await ref.read(fomoResetServiceProvider).completeReset(
      id: state.sessionId,
      answers: state.answers,
      durationSeconds: defaultBreathingSeconds,
      cooldownCompleted: true,
    );

    state = state.copyWith(
      remainingSeconds: 0,
      isRunning: false,
      isCompleted: true,
      restoredFromDraft: false,
      clearStageStartedAt: true,
      stageDurationSeconds: 0,
    );
  }

  void _startTicker() {
    _stopTicker();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      unawaited(_syncWithClock());
    });
  }

  void _stopTicker() {
    _ticker?.cancel();
    _ticker = null;
  }
}
