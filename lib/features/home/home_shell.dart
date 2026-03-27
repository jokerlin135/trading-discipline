import 'package:flutter/material.dart';
import 'package:trading_discipline/l10n/app_localizations.dart';
import 'package:trading_discipline/features/gate/gate_screen.dart';
import 'package:trading_discipline/features/home/home_screen.dart';
import 'package:trading_discipline/features/log/emotion_log_screen.dart';
import 'package:trading_discipline/features/reset/reset_screen.dart';
import 'package:trading_discipline/features/settings/settings_screen.dart';
import 'package:trading_discipline/features/stats/stats_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final screens = <Widget>[
      HomeScreen(
        onOpenGate: () => _push(context, const GateScreen()),
        onOpenReset: () => _push(context, const ResetScreen()),
      ),
      const StatsScreen(),
      const EmotionLogScreen(),
      const SettingsScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) => setState(() => _index = value),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home_rounded),
            label: l10n.navHome,
          ),
          NavigationDestination(
            icon: const Icon(Icons.insights_outlined),
            selectedIcon: const Icon(Icons.insights),
            label: l10n.navPatterns,
          ),
          NavigationDestination(
            icon: const Icon(Icons.psychology_alt_outlined),
            selectedIcon: const Icon(Icons.psychology_alt),
            label: l10n.navLog,
          ),
          NavigationDestination(
            icon: const Icon(Icons.tune_outlined),
            selectedIcon: const Icon(Icons.tune),
            label: l10n.navSettings,
          ),
        ],
      ),
    );
  }

  Future<void> _push(BuildContext context, Widget screen) {
    return Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => screen));
  }
}
