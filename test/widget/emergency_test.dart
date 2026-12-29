 // test/widget/emergency_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pro_sogia/app/app.dart';
import 'package:pro_sogia/features/dashboard/presentation/pages/dashboard_page.dart';

import '../helpers/test_overrides.dart';

Future<void> _login(WidgetTester tester) async {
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
expect(find.byType(DashboardPage), findsOneWidget);
}

Future<void> _scrollToEmergency(WidgetTester tester) async {
final listView = find.descendant(
of: find.byType(DashboardPage),
matching: find.byType(ListView),
);

// Reset scroll to top so the emergency section (item #3) is always
// within the built window — prevents dragUntilVisible failing after
// the layout shrinks (banner → button) and scroll position stays high.
final scrollable = find.descendant(
of: listView,
matching: find.byType(Scrollable),
);
tester.state<ScrollableState>(scrollable).position.jumpTo(0);
await tester.pumpAndSettle();

await tester.dragUntilVisible(
find.byWidgetPredicate(
(w) =>
w is Text &&
(w.data == 'إيقاف طوارئ' || w.data == 'استئناف الري'),
),
listView,
const Offset(0, -200),
);
await tester.pumpAndSettle();
}

void main() {
testWidgets('emergency stop button visible initially', (tester) async {
await _login(tester);
await _scrollToEmergency(tester);

expect(find.text('إيقاف طوارئ'), findsOneWidget);
expect(find.text('الطوارئ نشطة'), findsNothing);
expect(find.text('استئناف الري'), findsNothing);
});

testWidgets('emergency stop flow: confirm → success → resume button appears',
(tester) async {
await _login(tester);
await _scrollToEmergency(tester);

await tester.tap(find.text('إيقاف طوارئ'));
await tester.pumpAndSettle();

expect(find.text('إيقاف الطوارئ الشامل'), findsOneWidget);

await tester.tap(
find.widgetWithText(ElevatedButton, 'تأكيد إيقاف الطوارئ'),
);
await tester.pump();
await tester.pump(const Duration(milliseconds: 500));
await tester.pumpAndSettle();

expect(find.text('تم تفعيل إيقاف الطوارئ'), findsOneWidget);

await tester.pump(const Duration(seconds: 5));
await tester.pumpAndSettle();

await _scrollToEmergency(tester);

expect(find.text('الطوارئ نشطة'), findsOneWidget);
expect(find.text('استئناف الري'), findsOneWidget);
expect(find.text('إيقاف طوارئ'), findsNothing);
});

testWidgets('resume flow: confirm → success → stop button returns',
(tester) async {
await _login(tester);

// First stop
await _scrollToEmergency(tester);
await tester.tap(find.text('إيقاف طوارئ'));
await tester.pumpAndSettle();
await tester.tap(
find.widgetWithText(ElevatedButton, 'تأكيد إيقاف الطوارئ'),
);
await tester.pump();
await tester.pump(const Duration(milliseconds: 500));
await tester.pumpAndSettle();
await tester.pump(const Duration(seconds: 5));
await tester.pumpAndSettle();

// Then resume
await _scrollToEmergency(tester);
await tester.tap(find.text('استئناف الري'));
await tester.pumpAndSettle();
expect(find.text('تأكيد استئناف الري'), findsOneWidget);

await tester.tap(
find.widgetWithText(ElevatedButton, 'تأكيد الاستئناف'),
);
await tester.pump();
await tester.pump(const Duration(milliseconds: 500));
await tester.pumpAndSettle();

expect(find.text('تم استئناف النظام'), findsOneWidget);
 await tester.pump(const Duration(seconds: 5));
await tester.pumpAndSettle();

await _scrollToEmergency(tester);

expect(find.text('إيقاف طوارئ'), findsOneWidget);
expect(find.text('الطوارئ نشطة'), findsNothing);
expect(find.text('استئناف الري'), findsNothing);
});
}