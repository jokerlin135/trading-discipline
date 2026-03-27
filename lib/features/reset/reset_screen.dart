import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:trading_discipline/l10n/app_localizations.dart';
import 'package:lottie/lottie.dart';
import 'package:trading_discipline/app/providers.dart';
import 'package:trading_discipline/core/theme/app_theme.dart';
import 'package:trading_discipline/core/utils/app_constants.dart';
import 'package:trading_discipline/core/utils/formatting.dart';
import 'package:trading_discipline/core/widgets/discipline_card.dart';
import 'package:trading_discipline/core/widgets/primary_button.dart';
import 'package:trading_discipline/data/app_models.dart';

class ResetScreen extends ConsumerStatefulWidget {
  const ResetScreen({super.key});

  @override
  ConsumerState<ResetScreen> createState() => _ResetScreenState();
}

class _ResetScreenState extends ConsumerState<ResetScreen>
    with WidgetsBindingObserver {
  final TextEditingController _answerController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(resetControllerProvider.notifier).initialize();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _answerController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      ref.read(resetControllerProvider.notifier).persistSnapshot();
    }

    if (state == AppLifecycleState.resumed) {
      ref.read(resetControllerProvider.notifier).handleResume();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(resetControllerProvider);

    if (state.isCompleted && !state.followUpQueued) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        ref.read(resetControllerProvider.notifier).markFollowUpQueued();
        await ref.read(followUpServiceProvider).createPrompt(
          kind: FollowUpKind.reset,
          sessionId: state.sessionId,
          title: l10n.followUpNotificationTitle,
          body: l10n.followUpResetNotificationBody,
        );
      });
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.resetTitle)),
      body: SafeArea(
        child:
            !state.initialized
                ? const Center(child: CircularProgressIndicator())
                : ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    DisciplineCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.resetTitle,
                            style: Theme.of(context).textTheme.headlineSmall
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            state.restoredFromDraft
                                ? l10n.resetRestored
                                : l10n.resetSubtitle,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: AppColors.textMuted),
                          ),
                          const SizedBox(height: 24),
                          Center(child: _ResetOrb(state: state)),
                          const SizedBox(height: 20),
                          if (state.isCompleted)
                            _CompletedState(
                              onRestart:
                                  () => ref
                                      .read(resetControllerProvider.notifier)
                                      .resetFlow(),
                            )
                          else if (state.stage == ResetStage.breathing &&
                              !state.isRunning)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.resetIntroBody,
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                const SizedBox(height: 16),
                                PrimaryButton(
                                  label: l10n.resetStartButton,
                                  icon: Icons.play_arrow_rounded,
                                  onPressed:
                                      () => ref
                                          .read(resetControllerProvider.notifier)
                                          .startBreathing(),
                                ),
                              ],
                            )
                          else if (state.stage == ResetStage.questions)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.resetQuestionCounter(
                                    state.currentQuestionIndex + 1,
                                    defaultResetQuestionIds.length,
                                  ),
                                  style: Theme.of(context).textTheme.labelLarge
                                      ?.copyWith(color: AppColors.accent),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  _questionText(l10n, state.currentQuestionIndex),
                                  style: Theme.of(context).textTheme.titleLarge
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                                const SizedBox(height: 16),
                                TextField(
                                  controller: _answerController,
                                  maxLines: 4,
                                  minLines: 3,
                                  decoration: InputDecoration(
                                    hintText: l10n.resetAnswerHint,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                PrimaryButton(
                                  label: l10n.resetContinueButton,
                                  onPressed: () async {
                                    await ref
                                        .read(resetControllerProvider.notifier)
                                        .submitAnswer(_answerController.text);
                                    _answerController.clear();
                                  },
                                ),
                              ],
                            )
                          else
                            Text(
                              l10n.resetCooldownBody(state.cooldownMinutes),
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
      ),
    );
  }

  String _questionText(AppLocalizations l10n, int index) {
    return switch (index) {
      0 => l10n.resetQuestionChasing,
      1 => l10n.resetQuestionInvalid,
      _ => l10n.resetQuestionMiss,
    };
  }
}

class _ResetOrb extends StatelessWidget {
  const _ResetOrb({required this.state});

  final FomoResetUiState state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    final label = switch (state.stage) {
      ResetStage.breathing => l10n.resetBreathingPhase,
      ResetStage.questions => l10n.resetQuestionPhase,
      ResetStage.cooldown => l10n.resetCooldownPhase,
    };

    return Container(
      width: 220,
      height: 220,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.accent, width: 2.5),
        gradient: const RadialGradient(
          colors: [Color(0x33E94560), Color(0x0016213E)],
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (!reduceMotion)
            Lottie.asset(
              'assets/animations/focus_pulse.json',
              repeat: state.stage != ResetStage.questions,
              fit: BoxFit.cover,
            )
          else
            Container(
              width: 172,
              height: 172,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.accentSoft),
              ),
            ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                state.stage == ResetStage.questions
                    ? '${state.currentQuestionIndex + 1}/3'
                    : formatCountdown(state.remainingSeconds),
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.w300,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                style: Theme.of(
                  context,
                ).textTheme.labelLarge?.copyWith(color: AppColors.accentSoft),
              ),
              if (reduceMotion) ...[
                const SizedBox(height: 6),
                Text(
                  l10n.resetReducedMotionHint,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _CompletedState extends StatelessWidget {
  const _CompletedState({required this.onRestart});

  final VoidCallback onRestart;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.resetCompletedTitle,
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.resetCompletedBody,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: AppColors.textMuted),
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          label: l10n.resetRestartButton,
          icon: Icons.replay_rounded,
          onPressed: onRestart,
        ),
      ],
    );
  }
}
