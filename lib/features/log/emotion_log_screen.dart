import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:trading_discipline/l10n/app_localizations.dart';
import 'package:trading_discipline/app/service_providers.dart';
import 'package:trading_discipline/core/theme/app_theme.dart';
import 'package:trading_discipline/core/utils/formatting.dart';
import 'package:trading_discipline/core/widgets/discipline_card.dart';
import 'package:trading_discipline/core/widgets/primary_button.dart';
import 'package:trading_discipline/data/app_models.dart';

class EmotionLogScreen extends ConsumerStatefulWidget {
  const EmotionLogScreen({super.key});

  @override
  ConsumerState<EmotionLogScreen> createState() => _EmotionLogScreenState();
}

class _EmotionLogScreenState extends ConsumerState<EmotionLogScreen> {
  final TextEditingController _noteController = TextEditingController();
  EmotionType _emotion = EmotionType.frustrated;
  TriggerTag _triggerTag = TriggerTag.twitter;
  bool _didTrade = false;
  double _regret = 3;
  bool _saving = false;

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final recentLogs = ref.watch(recentEmotionLogsProvider);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
          children: [
            Text(
              l10n.logTitle,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.logSubtitle,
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
                    l10n.logEmotionSection,
                    style: Theme.of(
                      context,
                    ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children:
                        EmotionType.values.map((emotion) {
                          final selected = emotion == _emotion;
                          return ChoiceChip(
                            selected: selected,
                            onSelected: (_) => setState(() => _emotion = emotion),
                            label: Text(
                              '${_emojiForEmotion(emotion)} ${_emotionLabel(l10n, emotion)}',
                            ),
                          );
                        }).toList(),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    l10n.logTriggerSection,
                    style: Theme.of(
                      context,
                    ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children:
                        TriggerTag.values.map((tag) {
                          return ChoiceChip(
                            selected: tag == _triggerTag,
                            onSelected: (_) => setState(() => _triggerTag = tag),
                            label: Text(_triggerLabel(l10n, tag)),
                          );
                        }).toList(),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _noteController,
                    maxLines: 3,
                    decoration: InputDecoration(hintText: l10n.logNoteHint),
                  ),
                  const SizedBox(height: 12),
                  SwitchListTile(
                    value: _didTrade,
                    onChanged: (value) => setState(() => _didTrade = value),
                    contentPadding: EdgeInsets.zero,
                    title: Text(l10n.logDidTrade),
                  ),
                  if (_didTrade) ...[
                    const SizedBox(height: 8),
                    Text(
                      l10n.logRegretSection,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    Slider(
                      value: _regret,
                      divisions: 4,
                      min: 1,
                      max: 5,
                      label: _regret.round().toString(),
                      onChanged: (value) => setState(() => _regret = value),
                    ),
                  ],
                  const SizedBox(height: 8),
                  PrimaryButton(
                    label: l10n.logSaveButton,
                    icon: Icons.bookmark_add_outlined,
                    onPressed: _saving ? null : _save,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              l10n.logRecentSection,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            recentLogs.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (_, _) => const SizedBox.shrink(),
              data: (items) {
                if (items.isEmpty) {
                  return DisciplineCard(
                    child: Text(
                      l10n.logEmptyState,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textMuted,
                      ),
                    ),
                  );
                }

                return Column(
                  children:
                      items.map((item) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: DisciplineCard(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _emojiForEmotion(item.emotion),
                                  style: const TextStyle(fontSize: 28),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        _emotionLabel(l10n, item.emotion),
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              fontWeight: FontWeight.w700,
                                            ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        _triggerLabel(l10n, item.triggerTag),
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall,
                                      ),
                                      if ((item.triggerNote ?? '').isNotEmpty)
                                        Padding(
                                          padding: const EdgeInsets.only(top: 6),
                                          child: Text(item.triggerNote!),
                                        ),
                                      const SizedBox(height: 6),
                                      Text(
                                        formatShortTimestamp(item.timestamp),
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _saving = true);
    await ref.read(emotionLogServiceProvider).logEmotion(
      emotion: _emotion,
      triggerTag: _triggerTag,
      triggerNote: _noteController.text.trim().isEmpty ? null : _noteController.text.trim(),
      didTrade: _didTrade,
      regretRating: _didTrade ? _regret.round() : null,
    );
    _noteController.clear();
    if (mounted) {
      setState(() => _saving = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.logSaved)));
    }
  }

  String _emojiForEmotion(EmotionType emotion) {
    return switch (emotion) {
      EmotionType.frustrated => '😤',
      EmotionType.anxious => '😰',
      EmotionType.greedy => '🤑',
      EmotionType.calm => '😌',
      EmotionType.angry => '😡',
    };
  }

  String _emotionLabel(AppLocalizations l10n, EmotionType emotion) {
    return switch (emotion) {
      EmotionType.frustrated => l10n.emotionFrustrated,
      EmotionType.anxious => l10n.emotionAnxious,
      EmotionType.greedy => l10n.emotionGreedy,
      EmotionType.calm => l10n.emotionCalm,
      EmotionType.angry => l10n.emotionAngry,
    };
  }

  String _triggerLabel(AppLocalizations l10n, TriggerTag trigger) {
    return switch (trigger) {
      TriggerTag.twitter => l10n.triggerTwitter,
      TriggerTag.priceAlert => l10n.triggerPriceAlert,
      TriggerTag.loss => l10n.triggerLoss,
      TriggerTag.boredom => l10n.triggerBoredom,
      TriggerTag.news => l10n.triggerNews,
      TriggerTag.other => l10n.triggerOther,
    };
  }
}
