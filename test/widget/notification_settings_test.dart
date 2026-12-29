// test/widget/notification_settings_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pro_sogia/app/app.dart';
import 'package:pro_sogia/features/notifications/presentation/pages/notification_settings_page.dart';

import '../helpers/test_overrides.dart';

Future<void> _openNotificationSettings(WidgetTester tester) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: testOverrides(),
      child: const SuqyaApp(),
    ),
  );
  await tester.pump();
  await tester.enterText(find.byType(TextFormField).at(0), 'farmer@suqya.demo');
  await tester.enterText(find.byType(TextFormField).at(1), '12345678');
  await tester.tap(find.widgetWithText(ElevatedButton, 'تسجيل الدخول'));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
  await tester.pumpAndSettle();

  // Profile tab → settings
  await tester.tap(find.text('الحساب'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('الإعدادات'));
  await tester.pumpAndSettle();

  // Scroll to notification settings tile
  await tester.scrollUntilVisible(
    find.text('إعدادات الإشعارات'),
    200,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.pumpAndSettle();

  await tester.tap(find.text('إعدادات الإشعارات'));
  await tester.pumpAndSettle();
  expect(find.byType(NotificationSettingsPage), findsOneWidget);
}

void main() {
  testWidgets('notification settings page shows 3 switches', (tester) async {
    await _openNotificationSettings(tester);

    expect(find.byType(SwitchListTile), findsNWidgets(3));
  });

  testWidgets('toggling critical switch updates its value', (tester) async {
    await _openNotificationSettings(tester);

    final criticalSwitch = find.ancestor(
      of: find.text('حرج'),
      matching: find.byType(SwitchListTile),
    );

    expect(tester.widget<SwitchListTile>(criticalSwitch.first).value, isTrue);

    await tester.tap(criticalSwitch.first);
    await tester.pumpAndSettle();

    expect(tester.widget<SwitchListTile>(criticalSwitch.first).value, isFalse);
  });

  testWidgets('test button sends notification when enabled', (tester) async {
    await _openNotificationSettings(tester);

    // Info is disabled by default → no SnackBar.
    await tester.tap(find.widgetWithText(OutlinedButton, 'معلوماتي'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('إشعار تجريبي — معلوماتي'), findsNothing);

    // Enable info.
    final infoSwitch = find
        .ancestor(
      of: find.text('معلوماتي'),
      matching: find.byType(SwitchListTile),
    )
        .first;
    await tester.ensureVisible(infoSwitch);
    await tester.pumpAndSettle();
    await tester.tap(infoSwitch);
    await tester.pumpAndSettle();

    // Try again → SnackBar appears.
    await tester.tap(find.widgetWithText(OutlinedButton, 'معلوماتي'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('إشعار تجريبي — معلوماتي'), findsOneWidget);

    // Let SnackBar timer expire.
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  });
}