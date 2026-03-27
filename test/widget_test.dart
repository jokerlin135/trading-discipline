import 'package:flutter_test/flutter_test.dart';
import 'package:trading_discipline/core/utils/formatting.dart';
import 'package:trading_discipline/data/daily_stats.dart';

void main() {
  test('formatCountdown renders mm:ss', () {
    expect(formatCountdown(5), '00:05');
    expect(formatCountdown(65), '01:05');
  });

  test('daily stats derives blocked trades', () {
    final stats = DailyStats(
      date: DateTime.utc(2026, 3, 27),
      gatesAttempted: 5,
      gatesPassed: 3,
      fomoResets: 2,
      tradesAfterReset: 1,
      impulsiveTrades: 1,
      disciplineStreak: 4,
    );

    expect(stats.blockedTrades, 2);
  });
}
