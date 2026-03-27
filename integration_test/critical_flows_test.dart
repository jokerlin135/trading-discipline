import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:integration_test/integration_test.dart';
import 'package:trading_discipline/app/app.dart';
import 'package:trading_discipline/app/service_providers.dart';
import 'package:trading_discipline/data/app_database.dart';
import 'package:trading_discipline/services/backup_service.dart';
import 'package:trading_discipline/services/notification_service.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;

  testWidgets('onboarding reaches home and opens gate/reset entry flow', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1280, 1600);
    addTearDown(tester.view.reset);

    final database = AppDatabase.test(NativeDatabase.memory());
    final notificationService = _FakeNotificationService();
    final backupService = _FakeBackupService(database);

    addTearDown(database.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWith((ref) => database),
          notificationServiceProvider.overrideWith((ref) => notificationService),
          backupServiceProvider.overrideWith((ref) => backupService),
        ],
        child: const DisciplineApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Tiếp tục'), findsOneWidget);

    await tester.tap(find.text('Tiếp tục'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Tiếp tục'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Vào app'));
    await tester.pumpAndSettle();

    final homeListFinder = find.byType(ListView).first;
    final gateButtonFinder = find.widgetWithText(ElevatedButton, 'Mở Gate');
    final resetButtonFinder = find.widgetWithText(ElevatedButton, 'Tôi đang FOMO');

    expect(gateButtonFinder, findsOneWidget);
    expect(find.text('FOMO Reset'), findsWidgets);

    await tester.dragUntilVisible(
      gateButtonFinder,
      homeListFinder,
      const Offset(0, -240),
    );
    await tester.tap(gateButtonFinder);
    await tester.pumpAndSettle();

    expect(find.text('Pre-Trade Gate'), findsWidgets);

    final unlockButtonFinder = find.widgetWithText(ElevatedButton, 'Mở khoá Gate');
    ElevatedButton unlockButton = tester.widget<ElevatedButton>(unlockButtonFinder);
    expect(unlockButton.onPressed, isNull);

    final checkboxes = find.byType(CheckboxListTile);
    expect(checkboxes, findsNWidgets(5));
    for (var index = 0; index < 5; index++) {
      await tester.tap(checkboxes.at(index));
      await tester.pumpAndSettle();
    }

    unlockButton = tester.widget<ElevatedButton>(unlockButtonFinder);
    expect(unlockButton.onPressed, isNotNull);

    await _popCurrentScreen(tester);

    await tester.dragUntilVisible(
      resetButtonFinder,
      homeListFinder,
      const Offset(0, -240),
    );
    await tester.tap(resetButtonFinder);
    await tester.pump();
    await _pumpUntilVisible(tester, find.text('Bắt đầu hít thở'));

    expect(find.text('FOMO Reset'), findsWidgets);
    expect(find.text('Bắt đầu hít thở'), findsOneWidget);
  });
}

class _FakeNotificationService extends NotificationService {
  @override
  Future<void> initialize() async {}

  @override
  Future<bool> requestPermissions() async => true;

  @override
  Future<void> scheduleDailyReminder({
    required int hour,
    required int minute,
    required String title,
    required String body,
  }) async {}

  @override
  Future<void> cancelDailyReminder() async {}

  @override
  Future<void> scheduleFollowUpReminder({
    required int notificationId,
    required DateTime scheduledAt,
    required String title,
    required String body,
  }) async {}

  @override
  Future<void> cancel(int notificationId) async {}

  @override
  Future<void> cancelAll() async {}
}

class _FakeBackupService extends BackupService {
  _FakeBackupService(super.database);

  @override
  Future<void> runIfNeeded() async {}
}

Future<void> _popCurrentScreen(WidgetTester tester) async {
  final backButtonFinder = find.byType(BackButton);
  if (backButtonFinder.evaluate().isNotEmpty) {
    await tester.tap(backButtonFinder);
  } else {
    tester.state<NavigatorState>(find.byType(Navigator).first).pop();
  }
  await tester.pumpAndSettle();
}

Future<void> _pumpUntilVisible(
  WidgetTester tester,
  Finder finder, {
  Duration timeout = const Duration(seconds: 5),
  Duration step = const Duration(milliseconds: 100),
}) async {
  final maxTicks = timeout.inMilliseconds ~/ step.inMilliseconds;
  for (var tick = 0; tick < maxTicks; tick++) {
    if (finder.evaluate().isNotEmpty) {
      return;
    }
    await tester.pump(step);
  }

  expect(finder, findsOneWidget);
}
