import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import 'package:trading_discipline/l10n/app_localizations.dart';
import 'package:trading_discipline/app/service_providers.dart';
import 'package:trading_discipline/core/theme/app_theme.dart';
import 'package:trading_discipline/core/utils/formatting.dart';
import 'package:trading_discipline/core/widgets/discipline_card.dart';
import 'package:trading_discipline/data/app_database.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final settings = ref.watch(appSettingsProvider);

    return Scaffold(
      body: SafeArea(
        child: settings.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, _) => const Center(child: CircularProgressIndicator()),
          data:
              (value) => ListView(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 120),
                children: [
                  Text(
                    l10n.settingsTitle,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.settingsSubtitle,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(color: AppColors.textMuted),
                  ),
                  const SizedBox(height: 20),
                  DisciplineCard(
                    child: Column(
                      children: [
                        SwitchListTile(
                          value: value.notificationsEnabled,
                          contentPadding: EdgeInsets.zero,
                          onChanged:
                              (enabled) => _toggleNotifications(
                                context,
                                ref,
                                enabled,
                              ),
                          title: Text(l10n.settingsNotificationsTitle),
                          subtitle: Text(l10n.settingsNotificationsBody),
                        ),
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(l10n.settingsReminderTimeTitle),
                          subtitle: Text(
                            value.reminderHour == null || value.reminderMinute == null
                                ? l10n.settingsNoReminder
                                : formatTimeLabel(
                                  value.reminderHour!,
                                  value.reminderMinute!,
                                ),
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: AppColors.accent,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: () => _pickTime(context, ref, value),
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
                          l10n.settingsCooldownTitle,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l10n.settingsCooldownBody,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textMuted,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l10n.settingsQuietHoursHint,
                          style: Theme.of(
                            context,
                          ).textTheme.bodySmall?.copyWith(
                            color: AppColors.accentSoft,
                          ),
                        ),
                        const SizedBox(height: 16),
                        DropdownButtonFormField<int>(
                          initialValue: value.cooldownMinutes,
                          items: List.generate(5, (index) {
                            final minutes = index + 1;
                            return DropdownMenuItem(
                              value: minutes,
                              child: Text(l10n.cooldownMinutes(minutes)),
                            );
                          }),
                          onChanged: (selected) {
                            if (selected != null) {
                              ref
                                  .read(settingsServiceProvider)
                                  .updateCooldownMinutes(selected);
                            }
                          },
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
                          l10n.settingsDataTitle,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.ios_share_outlined),
                          title: Text(l10n.settingsExportTitle),
                          subtitle: Text(l10n.settingsExportBody),
                          onTap: () => _exportData(context, ref),
                        ),
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(
                            Icons.delete_outline,
                            color: Colors.redAccent,
                          ),
                          title: Text(
                            l10n.settingsDeleteTitle,
                            style: const TextStyle(color: Colors.redAccent),
                          ),
                          subtitle: Text(l10n.settingsDeleteBody),
                          onTap: () => _confirmDelete(context, ref),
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
                          l10n.settingsLegalTitle,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l10n.settingsLegalBody,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textMuted,
                          ),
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

  Future<void> _toggleNotifications(
    BuildContext context,
    WidgetRef ref,
    bool enabled,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    var resolved = enabled;
    if (enabled) {
      resolved = await ref.read(notificationServiceProvider).requestPermissions();
      if (!resolved && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.onboardingPermissionDenied)),
        );
      }
    }

    await ref.read(settingsServiceProvider).updateNotificationsEnabled(
      enabled: resolved,
      reminderTitle: l10n.dailyReminderTitle,
      reminderBody: l10n.dailyReminderBody,
    );
  }

  Future<void> _pickTime(
    BuildContext context,
    WidgetRef ref,
    AppSetting settings,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(
        hour: settings.reminderHour ?? 20,
        minute: settings.reminderMinute ?? 30,
      ),
    );

    if (picked == null) {
      return;
    }

    if (!ref.read(notificationServiceProvider).isAllowedReminderTime(
      picked.hour,
      picked.minute,
    )) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.settingsQuietHoursHint)),
        );
      }
      return;
    }

    await ref.read(settingsServiceProvider).updateReminder(
      reminderHour: picked.hour,
      reminderMinute: picked.minute,
      notificationsEnabled: settings.notificationsEnabled,
      reminderTitle: l10n.dailyReminderTitle,
      reminderBody: l10n.dailyReminderBody,
    );
  }

  Future<void> _exportData(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final file = await ref.read(dataManagementServiceProvider).exportJson();
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path)],
        text: l10n.settingsExportShareText,
      ),
    );

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.settingsExportSuccess)),
      );
    }
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder:
          (dialogContext) => AlertDialog(
            title: Text(l10n.settingsDeleteConfirmTitle),
            content: Text(l10n.settingsDeleteConfirmBody),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(false),
                child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
              ),
              FilledButton(
                onPressed: () => Navigator.of(dialogContext).pop(true),
                child: Text(l10n.settingsDeleteConfirmAction),
              ),
            ],
          ),
    );

    if (confirmed != true) {
      return;
    }

    await ref.read(dataManagementServiceProvider).deleteAllLocalData();
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.settingsDeleteSuccess)),
      );
    }
  }
}
