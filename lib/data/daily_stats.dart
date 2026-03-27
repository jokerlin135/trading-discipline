import 'package:trading_discipline/data/app_models.dart';

class DailyStats {
  const DailyStats({
    required this.date,
    required this.gatesAttempted,
    required this.gatesPassed,
    required this.fomoResets,
    required this.tradesAfterReset,
    required this.impulsiveTrades,
    required this.disciplineStreak,
    this.topEmotion,
    this.topTrigger,
  });

  final DateTime date;
  final int gatesAttempted;
  final int gatesPassed;
  final int fomoResets;
  final int tradesAfterReset;
  final int impulsiveTrades;
  final int disciplineStreak;
  final EmotionType? topEmotion;
  final TriggerTag? topTrigger;

  int get blockedTrades => gatesAttempted - gatesPassed;
}
