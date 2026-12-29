// test/widget/alert_detail_actions_test.dart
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
  await tester.tap(find.text('التنبيهات'));
  await tester.pumpAndSettle();
  expect(find.byType(AlertsPage), findsOneWidget);
}

Future<void> _scrollSheetTo(WidgetTester tester, String text) async {
  final sheetListView = find.descendant(
    of: find.byType(DraggableScrollableSheet),
    matching: find.byType(ListView),
  );
  await tester.dragUntilVisible(
    find.text(text),
    sheetListView,
    const Offset(0, -200),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('unreviewed + unresolved alert shows both buttons',
          (tester) async {
        await _login(tester);
        await _openAlerts(tester);

        await tester.tap(find.text('جفاف محتمل في التربة'));
        await tester.pumpAndSettle();

        await _scrollSheetTo(tester, 'تم الحل');

        expect(find.text('تمت المراجعة'), findsOneWidget);
        expect(find.text('تم الحل'), findsOneWidget);
      });

  testWidgets('already-reviewed alert hides the review button',
          (tester) async {
        await _login(tester);
        await _openAlerts(tester);

        await tester.tap(find.text('تشغيل المضخة دون تدفق'));
        await tester.pumpAndSettle();

        await _scrollSheetTo(tester, 'تم الحل');

        expect(find.text('تمت المراجعة'), findsNothing);
        expect(find.text('تم الحل'), findsOneWidget);
      });

  testWidgets('resolved alert hides both buttons and shows resolved banner',
          (tester) async {
        await _login(tester);
        await _openAlerts(tester);

        // Scroll the alerts list to reach the oldest item (a6).
        await tester.dragUntilVisible(
          find.text('عودة الاتصال مع ESP32'),
          find.descendant(
            of: find.byType(AlertsPage),
            matching: find.byType(ListView),
          ),
          const Offset(0, -200),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('عودة الاتصال مع ESP32'));
        await tester.pumpAndSettle();

        await _scrollSheetTo(tester, 'تم حل هذا التنبيه');

        expect(find.text('تم حل هذا التنبيه'), findsOneWidget);
        expect(find.text('تم الحل'), findsNothing);
        expect(find.text('تمت المراجعة'), findsNothing);
      });
}