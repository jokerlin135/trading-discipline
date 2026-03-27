import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:trading_discipline/l10n/app_localizations.dart';
import 'package:trading_discipline/app/service_providers.dart';
import 'package:trading_discipline/core/theme/app_theme.dart';
import 'package:trading_discipline/features/home/home_shell.dart';
import 'package:trading_discipline/features/onboarding/onboarding_screen.dart';

class DisciplineApp extends ConsumerWidget {
  const DisciplineApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bootstrap = ref.watch(bootstrapProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      theme: AppTheme.dark(),
      locale: const Locale('vi'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: bootstrap.when(
        loading: () => const _LoadingScreen(),
        error: (_, _) => const _LoadingScreen(),
        data: (_) => const _RootView(),
      ),
    );
  }
}

class _RootView extends ConsumerWidget {
  const _RootView();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(appSettingsProvider);

    return settings.when(
      loading: _LoadingScreen.new,
      error: (_, _) => const _LoadingScreen(),
      data: (value) {
        if (!value.onboardingCompleted) {
          return const OnboardingScreen();
        }

        return const HomeShell();
      },
    );
  }
}

class _LoadingScreen extends StatelessWidget {
  const _LoadingScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
