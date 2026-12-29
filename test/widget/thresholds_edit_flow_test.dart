// test/widget/thresholds_edit_flow_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pro_sogia/app/app.dart';
import 'package:pro_sogia/features/zones/presentation/pages/zone_detail_page.dart';

import '../helpers/test_overrides.dart';

Future<void> _loginAndOpenZone1(WidgetTester tester) async {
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

  // Emergency section pushed Zone 1 behind the bottom nav → scroll into view.
  await tester.ensureVisible(find.text('Zone 1'));
  await tester.pumpAndSettle();

  await tester.tap(find.text('Zone 1'));
  await tester.pumpAndSettle();
  expect(find.byType(ZoneDetailPage), findsOneWidget);
}

Future<void> _scrollToEditButton(WidgetTester tester) async {
  final listView = find.descendant(
    of: find.byType(ZoneDetailPage),
    matching: find.byType(ListView),
  );
  await tester.dragUntilVisible(
    find.text('تعديل'),
    listView,
    const Offset(0, -200),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('thresholds card shows edit button', (tester) async {
    await _loginAndOpenZone1(tester);
    await _scrollToEditButton(tester);

    expect(find.text('تعديل'), findsOneWidget);
  });

  testWidgets('tapping edit opens sheet with two fields', (tester) async {
    await _loginAndOpenZone1(tester);
    await _scrollToEditButton(tester);

    await tester.tap(find.text('تعديل'));
    await tester.pumpAndSettle();

    expect(find.text('تعديل حدود الرطوبة'), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(2));
  });

  testWidgets('validation rejects start >= stop', (tester) async {
    await _loginAndOpenZone1(tester);
    await _scrollToEditButton(tester);
    await tester.tap(find.text('تعديل'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), '50');
    await tester.enterText(find.byType(TextFormField).at(1), '50');
    await tester.tap(find.widgetWithText(ElevatedButton, 'حفظ'));
    await tester.pumpAndSettle();

    expect(
      find.text('حد البدء يجب أن يكون أقل من حد الإيقاف'),
      findsOneWidget,
    );
    expect(find.text('تأكيد التعديل'), findsNothing);
  });

  testWidgets('valid flow shows confirmation then success snackbar',
          (tester) async {
        await _loginAndOpenZone1(tester);
        await _scrollToEditButton(tester);
        await tester.tap(find.text('تعديل'));
        await tester.pumpAndSettle();

        await tester.enterText(find.byType(TextFormField).at(0), '25');
        await tester.enterText(find.byType(TextFormField).at(1), '50');
        await tester.tap(find.widgetWithText(ElevatedButton, 'حفظ'));
        await tester.pumpAndSettle();

        expect(find.text('تأكيد التعديل'), findsOneWidget);

        // Scope to dialog — chart Y-axis also renders "25%".
        final inDialog = find.byType(AlertDialog);
        expect(
          find.descendant(of: inDialog, matching: find.text('25%')),
          findsOneWidget,
        );
        expect(
          find.descendant(of: inDialog, matching: find.text('50%')),
          findsOneWidget,
        );

        await tester.tap(find.widgetWithText(ElevatedButton, 'تأكيد'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 500));
        await tester.pumpAndSettle();

        expect(find.text('تم تحديث الحدود بنجاح'), findsOneWidget);

        await tester.pump(const Duration(seconds: 5));
        await tester.pumpAndSettle();
      });
}