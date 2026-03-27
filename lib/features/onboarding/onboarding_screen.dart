import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:trading_discipline/l10n/app_localizations.dart';
import 'package:trading_discipline/app/service_providers.dart';
import 'package:trading_discipline/core/theme/app_theme.dart';
import 'package:trading_discipline/core/widgets/discipline_card.dart';
import 'package:trading_discipline/core/widgets/primary_button.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _page = 0;
  bool _notificationsEnabled = true;
  bool _submitting = false;
  TimeOfDay _time = const TimeOfDay(hour: 20, minute: 30);

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Expanded(
                child: PageView(
                  controller: _pageController,
                  onPageChanged: (value) => setState(() => _page = value),
                  children: [
                    _Slide(
                      icon: Icons.show_chart_rounded,
                      title: l10n.onboardingTitle1,
                      body: l10n.onboardingBody1,
                      noteTitle: l10n.onboardingDisclaimerTitle,
                      noteBody: l10n.onboardingDisclaimerBody,
                    ),
                    _Slide(
                      icon: Icons.shield_moon_rounded,
                      title: l10n.onboardingTitle2,
                      body: l10n.onboardingBody2,
                    ),
                    _SetupSlide(
                      time: _time,
                      notificationsEnabled: _notificationsEnabled,
                      onPickTime: _pickTime,
                      onToggleNotifications:
                          (value) =>
                              setState(() => _notificationsEnabled = value),
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) {
                  final active = index == _page;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: active ? 28 : 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: active ? AppColors.accent : AppColors.stroke,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 20),
              PrimaryButton(
                label:
                    _page == 2
                        ? l10n.onboardingFinishButton
                        : l10n.onboardingContinueButton,
                onPressed: _submitting ? null : _advance,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _advance() async {
    final l10n = AppLocalizations.of(context)!;

    if (_page < 2) {
      await _pageController.nextPage(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
      );
      return;
    }

    if (_notificationsEnabled &&
        !ref.read(notificationServiceProvider).isAllowedReminderTime(
          _time.hour,
          _time.minute,
        )) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.settingsQuietHoursHint)),
      );
      return;
    }

    setState(() => _submitting = true);
    var enabled = _notificationsEnabled;
    if (enabled) {
      enabled = await ref.read(notificationServiceProvider).requestPermissions();
      if (!enabled && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.onboardingPermissionDenied)),
        );
      }
    }

    await ref.read(settingsServiceProvider).completeOnboarding(
      reminderHour: _time.hour,
      reminderMinute: _time.minute,
      notificationsEnabled: enabled,
      reminderTitle: l10n.dailyReminderTitle,
      reminderBody: l10n.dailyReminderBody,
    );

    if (mounted) {
      setState(() => _submitting = false);
    }
  }

  Future<void> _pickTime() async {
    final time = await showTimePicker(context: context, initialTime: _time);
    if (time != null) {
      setState(() => _time = time);
    }
  }
}

class _Slide extends StatelessWidget {
  const _Slide({
    required this.icon,
    required this.title,
    required this.body,
    this.noteTitle,
    this.noteBody,
  });

  final IconData icon;
  final String title;
  final String body;
  final String? noteTitle;
  final String? noteBody;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: DisciplineCard(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 72, color: AppColors.accent),
            const SizedBox(height: 24),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              body,
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(color: AppColors.textMuted),
            ),
            if (noteTitle != null && noteBody != null) ...[
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surfaceElevated,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.stroke),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      noteTitle!,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      noteBody!,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SetupSlide extends StatelessWidget {
  const _SetupSlide({
    required this.time,
    required this.notificationsEnabled,
    required this.onPickTime,
    required this.onToggleNotifications,
  });

  final TimeOfDay time;
  final bool notificationsEnabled;
  final VoidCallback onPickTime;
  final ValueChanged<bool> onToggleNotifications;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: DisciplineCard(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.onboardingTitle3,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              l10n.onboardingBody3,
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(color: AppColors.textMuted),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.settingsQuietHoursHint,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppColors.accentSoft),
            ),
            const SizedBox(height: 24),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.onboardingTimeLabel),
              subtitle: Text(
                time.format(context),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.accent,
                  fontWeight: FontWeight.w700,
                ),
              ),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: onPickTime,
            ),
            SwitchListTile(
              value: notificationsEnabled,
              onChanged: onToggleNotifications,
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.onboardingNotificationsTitle),
              subtitle: Text(l10n.onboardingNotificationsBody),
            ),
          ],
        ),
      ),
    );
  }
}
