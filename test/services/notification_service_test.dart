import 'package:flutter_test/flutter_test.dart';
import 'package:trading_discipline/services/notification_service.dart';

void main() {
  final service = NotificationService();

  group('NotificationService quiet hours', () {
    test('isAllowedReminderTime respects 23:00-07:00 policy', () {
      expect(service.isAllowedReminderTime(22, 59), isTrue);
      expect(service.isAllowedReminderTime(23, 0), isFalse);
      expect(service.isAllowedReminderTime(6, 59), isFalse);
      expect(service.isAllowedReminderTime(7, 0), isTrue);
    });

    test('normalizeToAllowedDateTime rolls late-night times to next morning', () {
      final normalized = service.normalizeToAllowedDateTime(
        DateTime(2026, 3, 27, 23, 15),
      );

      expect(normalized, DateTime(2026, 3, 28, 7, 0));
    });

    test('normalizeToAllowedDateTime lifts early-morning times to same-day 07:00', () {
      final normalized = service.normalizeToAllowedDateTime(
        DateTime(2026, 3, 27, 5, 30),
      );

      expect(normalized, DateTime(2026, 3, 27, 7, 0));
    });
  });
}
