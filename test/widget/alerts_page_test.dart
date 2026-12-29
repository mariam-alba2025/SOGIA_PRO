// test/widget/alerts_page_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pro_sogia/app/app.dart';
import 'package:pro_sogia/features/alerts/presentation/pages/alerts_page.dart';
import 'package:pro_sogia/features/dashboard/presentation/pages/dashboard_page.dart';
import '../helpers/test_overrides.dart';

Future<void> _login(WidgetTester tester) async {
  await tester.pumpWidget(ProviderScope(
    overrides: testOverrides(),
    child: const SuqyaApp(),
  ));
  await tester.pump();
  await tester.enterText(find.byType(TextFormField).at(0), 'farmer@suqya.demo');
  await tester.enterText(find.byType(TextFormField).at(1), '12345678');
  await tester.tap(find.widgetWithText(ElevatedButton, 'تسجيل الدخول'));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
  await tester.pumpAndSettle();
  expect(find.byType(DashboardPage), findsOneWidget);
}

Future<void> _openAlerts(WidgetTester tester) async {
  // Tab «التنبيهات» in the bottom navigation — always visible.
  await tester.tap(find.text('التنبيهات'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('alerts page shows demo alerts', (tester) async {
    await _login(tester);
    await _openAlerts(tester);

    expect(find.byType(AlertsPage), findsOneWidget);
    expect(find.text('جفاف محتمل في التربة'), findsOneWidget);
    expect(find.text('تشغيل المضخة دون تدفق'), findsOneWidget);
    expect(find.text('ارتفاع ملوحة في Zone 2'), findsOneWidget);
  });

  testWidgets('filtering by critical hides warnings', (tester) async {
    await _login(tester);
    await _openAlerts(tester);

    await tester.tap(find.widgetWithText(ChoiceChip, 'حرج'));
    await tester.pumpAndSettle();

    expect(find.text('جفاف محتمل في التربة'), findsOneWidget);
    expect(find.text('تشغيل المضخة دون تدفق'), findsOneWidget);
    expect(find.text('ارتفاع ملوحة في Zone 2'), findsNothing);
  });

  testWidgets('tapping an alert opens detail sheet', (tester) async {
    await _login(tester);
    await _openAlerts(tester);

    await tester.tap(find.text('جفاف محتمل في التربة'));
    await tester.pumpAndSettle();

    expect(find.text('الإجراء المقترح'), findsOneWidget);
    expect(find.text('السبب'), findsOneWidget);
  });
}