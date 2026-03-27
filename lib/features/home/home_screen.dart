import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:trading_discipline/l10n/app_localizations.dart';
import 'package:trading_discipline/app/service_providers.dart';
import 'package:trading_discipline/core/theme/app_theme.dart';
import 'package:trading_discipline/core/widgets/discipline_card.dart';
import 'package:trading_discipline/core/widgets/primary_button.dart';
import 'package:trading_discipline/data/app_database.dart';
import 'package:trading_discipline/data/app_models.dart';
import 'package:trading_discipline/data/daily_stats.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({
    super.key,
    required this.onOpenGate,
    required this.onOpenReset,
  });

  final VoidCallback onOpenGate;
  final VoidCallback onOpenReset;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final stats = ref.watch(dailyStatsProvider);
    final followUp = ref.watch(dueFollowUpProvider);

    return Scaffold(
      body: SafeArea(
        child: stats.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, _) => const Center(child: CircularProgressIndicator()),
          data:
              (daily) => ListView(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
                children: [
                  Text(
                    l10n.homeEyebrow,
                    style: Theme.of(
                      context,
                    ).textTheme.labelLarge?.copyWith(color: AppColors.accent),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.homeTitle,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.homeSubtitle(daily.disciplineStreak),
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(color: AppColors.textMuted),
                  ),
                  const SizedBox(height: 20),
                  followUp.maybeWhen(
                    data:
                        (prompt) =>
                            prompt == null
                                ? const SizedBox.shrink()
                                : Padding(
                                  padding: const EdgeInsets.only(bottom: 16),
                                  child: DisciplineCard(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          prompt.kind == FollowUpKind.gate
                                              ? l10n.followUpGateTitle
                                              : l10n.followUpResetTitle,
                                          style: Theme.of(
                                            context,
                                          ).textTheme.titleMedium?.copyWith(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          prompt.kind == FollowUpKind.gate
                                              ? l10n.followUpGateQuestion
                                              : l10n.followUpResetQuestion,
                                          style:
                                              Theme.of(context).textTheme.bodyMedium,
                                        ),
                                        const SizedBox(height: 16),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: OutlinedButton(
                                                onPressed:
                                                    () => _answerPrompt(
                                                      context,
                                                      ref,
                                                      prompt,
                                                      false,
                                                    ),
                                                child: Text(l10n.answerNo),
                                              ),
                                            ),
                                            const SizedBox(width: 12),
                                            Expanded(
                                              child: PrimaryButton(
                                                label: l10n.answerYes,
                                                onPressed:
                                                    () => _answerPrompt(
                                                      context,
                                                      ref,
                                                      prompt,
                                                      true,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                    orElse: SizedBox.shrink,
                  ),
                  _StatsRow(stats: daily),
                  const SizedBox(height: 20),
                  DisciplineCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.lock_clock, color: AppColors.accent),
                            const SizedBox(width: 10),
                            Text(
                              l10n.gateCardTitle,
                              style: Theme.of(
                                context,
                              ).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        ...List.generate(5, (index) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Row(
                              children: [
                                Container(
                                  width: 18,
                                  height: 18,
                                  decoration: BoxDecoration(
                                    border: Border.all(color: AppColors.accent),
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(_gateLabel(l10n, index)),
                                ),
                              ],
                            ),
                          );
                        }),
                        const SizedBox(height: 8),
                        Text(
                          l10n.gateCardHint,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 16),
                        PrimaryButton(
                          label: l10n.gateOpenButton,
                          icon: Icons.shield_outlined,
                          onPressed: onOpenGate,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  DisciplineCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.resetHeroTitle,
                          style: Theme.of(
                            context,
                          ).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l10n.resetHeroBody,
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: AppColors.textMuted,
                              ),
                        ),
                        const SizedBox(height: 16),
                        PrimaryButton(
                          label: l10n.resetHeroButton,
                          icon: Icons.bolt,
                          onPressed: onOpenReset,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
        ),
      ),
    );
  }

  Future<void> _answerPrompt(
    BuildContext context,
    WidgetRef ref,
    FollowUpPrompt prompt,
    bool answer,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    await ref.read(followUpServiceProvider).answerPrompt(prompt, answer);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.followUpSaved)),
      );
    }
  }

  String _gateLabel(AppLocalizations l10n, int index) {
    return switch (index) {
      0 => l10n.gateStopLoss,
      1 => l10n.gateRiskReward,
      2 => l10n.gateNotRevenge,
      3 => l10n.gateWaitedSetup,
      _ => l10n.gateAcceptLoss,
    };
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.stats});

  final DailyStats stats;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        _StatTile(
          value: '${stats.blockedTrades}',
          label: l10n.homeBlockedTrades,
        ),
        _StatTile(
          value: '${stats.fomoResets}',
          label: l10n.homeResetCount,
        ),
        _StatTile(
          value: '${stats.disciplineStreak}',
          label: l10n.homeStreak,
        ),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: (MediaQuery.sizeOf(context).width - 52) / 3,
      child: DisciplineCard(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        child: Column(
          children: [
            Text(
              value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
                color: AppColors.accent,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppColors.textMuted),
            ),
          ],
        ),
      ),
    );
  }
}
