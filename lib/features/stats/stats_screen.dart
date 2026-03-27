import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:trading_discipline/l10n/app_localizations.dart';
import 'package:trading_discipline/app/service_providers.dart';
import 'package:trading_discipline/core/theme/app_theme.dart';
import 'package:trading_discipline/core/widgets/discipline_card.dart';
import 'package:trading_discipline/data/app_models.dart';

class StatsScreen extends ConsumerWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final stats = ref.watch(dailyStatsProvider);
    final weeklyProgress = ref.watch(weeklyDataPointsProvider);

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
                    l10n.patternsTitle,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.patternsSubtitle,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(color: AppColors.textMuted),
                  ),
                  const SizedBox(height: 20),
                  DisciplineCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.todayStatsTitle,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _MetricRow(
                          label: l10n.statsGatesAttempted,
                          value: '${daily.gatesAttempted}',
                        ),
                        _MetricRow(
                          label: l10n.statsGatesPassed,
                          value: '${daily.gatesPassed}',
                        ),
                        _MetricRow(
                          label: l10n.statsFomoResets,
                          value: '${daily.fomoResets}',
                        ),
                        _MetricRow(
                          label: l10n.statsTradesAfterReset,
                          value: '${daily.tradesAfterReset}',
                        ),
                        _MetricRow(
                          label: l10n.statsTopEmotion,
                          value: _emotionLabel(l10n, daily.topEmotion),
                        ),
                        _MetricRow(
                          label: l10n.statsTopTrigger,
                          value: _triggerLabel(l10n, daily.topTrigger),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  weeklyProgress.when(
                    loading: () => const SizedBox.shrink(),
                    error: (_, _) => const SizedBox.shrink(),
                    data: (points) {
                      final ratio = (points / 7).clamp(0.0, 1.0);
                      return DisciplineCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.patternProgressTitle,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              l10n.patternProgressBody(points, 7),
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(color: AppColors.textMuted),
                            ),
                            const SizedBox(height: 16),
                            LinearProgressIndicator(
                              value: ratio,
                              minHeight: 10,
                              borderRadius: BorderRadius.circular(999),
                              backgroundColor: AppColors.surfaceElevated,
                              valueColor: const AlwaysStoppedAnimation(
                                AppColors.accent,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              l10n.patternProgressHint,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
        ),
      ),
    );
  }

  String _emotionLabel(AppLocalizations l10n, EmotionType? emotion) {
    return switch (emotion) {
      EmotionType.frustrated => l10n.emotionFrustrated,
      EmotionType.anxious => l10n.emotionAnxious,
      EmotionType.greedy => l10n.emotionGreedy,
      EmotionType.calm => l10n.emotionCalm,
      EmotionType.angry => l10n.emotionAngry,
      null => l10n.statsNoData,
    };
  }

  String _triggerLabel(AppLocalizations l10n, TriggerTag? trigger) {
    return switch (trigger) {
      TriggerTag.twitter => l10n.triggerTwitter,
      TriggerTag.priceAlert => l10n.triggerPriceAlert,
      TriggerTag.loss => l10n.triggerLoss,
      TriggerTag.boredom => l10n.triggerBoredom,
      TriggerTag.news => l10n.triggerNews,
      TriggerTag.other => l10n.triggerOther,
      null => l10n.statsNoData,
    };
  }
}

class _MetricRow extends StatelessWidget {
  const _MetricRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.textMuted),
            ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
