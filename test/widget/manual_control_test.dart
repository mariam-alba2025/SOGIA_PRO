 // test/widget/manual_control_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pro_sogia/app/app.dart';
import 'package:pro_sogia/features/zones/presentation/pages/zone_detail_page.dart';
import 'package:pro_sogia/features/zones/presentation/widgets/manual_control_section.dart';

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

Future<void> _scrollToManualControl(WidgetTester tester) async {
final listView = find.descendant(
of: find.byType(ZoneDetailPage),
matching: find.byType(ListView),
);
await tester.dragUntilVisible(
find.byType(ManualControlSection),
listView,
const Offset(0, -200),
);
await tester.pumpAndSettle();
}

Finder _inControl(String text) => find.descendant(
of: find.byType(ManualControlSection),
matching: find.text(text),
);

void main() {
testWidgets('zone 1 shows only start button initially', (tester) async {
await _loginAndOpenZone1(tester);
await _scrollToManualControl(tester);

expect(_inControl('بدء الري يدوياً'), findsOneWidget);
expect(_inControl('إيقاف الري'), findsNothing);
expect(_inControl('استئناف التحكم التلقائي'), findsNothing);
});

testWidgets('start flow: warning dialog when moisture >= threshold',
(tester) async {
await _loginAndOpenZone1(tester);
await _scrollToManualControl(tester);

await tester.tap(_inControl('بدء الري يدوياً'));
await tester.pumpAndSettle();

expect(find.text('تأكيد بدء الري'), findsOneWidget);
expect(find.textContaining('Zone 1'), findsWidgets);
expect(find.textContaining('الرطوبة الحالية: 68%'), findsOneWidget);
expect(find.textContaining('التربة لا تحتاج للري حالياً'), findsOneWidget);
});

testWidgets('full start flow: confirm → success → state updated',
(tester) async {
await _loginAndOpenZone1(tester);
await _scrollToManualControl(tester);

await tester.tap(_inControl('بدء الري يدوياً'));
await tester.pumpAndSettle();

await tester.tap(find.widgetWithText(ElevatedButton, 'تأكيد التشغيل'));
await tester.pump();
await tester.pump(const Duration(milliseconds: 500));
await tester.pumpAndSettle();

expect(find.text('تم بدء الري يدوياً'), findsOneWidget);

await tester.pump(const Duration(seconds: 5));
await tester.pumpAndSettle();

await _scrollToManualControl(tester);

expect(_inControl('إيقاف الري'), findsOneWidget);
expect(_inControl('بدء الري يدوياً'), findsNothing);
});

testWidgets('stop flow: confirm → success → resume button appears',
(tester) async {
await _loginAndOpenZone1(tester);
await _scrollToManualControl(tester);

await tester.tap(_inControl('بدء الري يدوياً'));
await tester.pumpAndSettle();
await tester.tap(find.widgetWithText(ElevatedButton, 'تأكيد التشغيل'));
await tester.pump();
await tester.pump(const Duration(milliseconds: 500));
await tester.pumpAndSettle();
await tester.pump(const Duration(seconds: 5));
await tester.pumpAndSettle();

await _scrollToManualControl(tester);
 await tester.tap(_inControl('إيقاف الري'));
await tester.pumpAndSettle();
expect(find.text('تأكيد إيقاف الري'), findsOneWidget);

await tester.tap(find.widgetWithText(ElevatedButton, 'تأكيد الإيقاف'));
await tester.pump();
await tester.pump(const Duration(milliseconds: 500));
await tester.pumpAndSettle();
await tester.pump(const Duration(seconds: 5));
await tester.pumpAndSettle();

await _scrollToManualControl(tester);

expect(_inControl('استئناف التحكم التلقائي'), findsOneWidget);
expect(_inControl('بدء الري يدوياً'), findsOneWidget);
expect(_inControl('إيقاف الري'), findsNothing);
});
}