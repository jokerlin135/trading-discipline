import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:trading_discipline/l10n/app_localizations.dart';
import 'package:trading_discipline/app/service_providers.dart';
import 'package:trading_discipline/core/theme/app_theme.dart';
import 'package:trading_discipline/core/utils/app_constants.dart';
import 'package:trading_discipline/core/widgets/discipline_card.dart';
import 'package:trading_discipline/core/widgets/primary_button.dart';

class GateScreen extends ConsumerStatefulWidget {
  const GateScreen({super.key});

  @override
  ConsumerState<GateScreen> createState() => _GateScreenState();
}

class _GateScreenState extends ConsumerState<GateScreen> {
  late final Map<String, bool> _checks = {
    for (final key in defaultGateCheckIds) key: false,
  };

  bool _submitting = false;

  bool get _passed => _checks.values.every((value) => value);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.gateTitle)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          DisciplineCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.gateTitle,
                  style: Theme.of(
                    context,
                  ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.gateSubtitle,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(color: AppColors.textMuted),
                ),
                const SizedBox(height: 20),
                ...defaultGateCheckIds.map(
                  (key) => CheckboxListTile(
                    value: _checks[key],
                    onChanged:
                        _submitting
                            ? null
                            : (value) => setState(() {
                              _checks[key] = value ?? false;
                            }),
                    title: Text(_labelFor(l10n, key)),
                    contentPadding: EdgeInsets.zero,
                    activeColor: AppColors.accent,
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.gateProgress(_checks.values.where((value) => value).length),
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: AppColors.accentSoft),
                ),
                const SizedBox(height: 20),
                PrimaryButton(
                  label: l10n.gateUnlockButton,
                  icon: Icons.lock_open_rounded,
                  onPressed:
                      _submitting || !_passed ? null : () => _saveSession(true),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed:
                      _submitting ? null : () => _saveSession(false),
                  child: Text(l10n.gateDismissButton),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _saveSession(bool passed) async {
    final l10n = AppLocalizations.of(context)!;
    setState(() => _submitting = true);
    await ref.read(gateServiceProvider).recordSession(
      checks: Map<String, bool>.from(_checks),
      passed: passed,
      reminderTitle: l10n.followUpNotificationTitle,
      reminderBody: l10n.followUpGateNotificationBody,
    );

    if (!mounted) {
      return;
    }

    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          passed ? l10n.gateUnlockedMessage : l10n.gateDismissedMessage,
        ),
      ),
    );
  }

  String _labelFor(AppLocalizations l10n, String key) {
    return switch (key) {
      'stopLoss' => l10n.gateStopLoss,
      'riskReward' => l10n.gateRiskReward,
      'notRevenge' => l10n.gateNotRevenge,
      'waitedSetup' => l10n.gateWaitedSetup,
      _ => l10n.gateAcceptLoss,
    };
  }
}
