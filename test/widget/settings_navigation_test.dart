// test/widget/settings_navigation_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pro_sogia/app/app.dart';
import 'package:pro_sogia/features/about/presentation/pages/about_page.dart';
import 'package:pro_sogia/features/help/presentation/pages/help_page.dart';
import 'package:pro_sogia/features/settings/presentation/pages/settings_page.dart';
import '../helpers/test_overrides.dart';

Future<void> _loginAndOpenProfile(WidgetTester tester) async {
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
  await tester.tap(find.text('الحساب'));
  await tester.pumpAndSettle();
}

Future<void> _scrollAndTap(WidgetTester tester, String text) async {
  await tester.scrollUntilVisible(
    find.text(text),
    200,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.ensureVisible(find.text(text));
  await tester.pumpAndSettle();
  await tester.tap(find.text(text));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('opens settings from profile', (tester) async {
    await _loginAndOpenProfile(tester);
    await tester.tap(find.text('الإعدادات'));
    await tester.pumpAndSettle();
    expect(find.byType(SettingsPage), findsOneWidget);
  });

  testWidgets('opens help from settings', (tester) async {
    await _loginAndOpenProfile(tester);
    await tester.tap(find.text('الإعدادات'));
    await tester.pumpAndSettle();
    await _scrollAndTap(tester, 'المساعدة والإرشادات');
    expect(find.byType(HelpPage), findsOneWidget);
  });

  testWidgets('opens about from settings', (tester) async {
    await _loginAndOpenProfile(tester);
    await tester.tap(find.text('الإعدادات'));
    await tester.pumpAndSettle();
    await _scrollAndTap(tester, 'عن النظام');
    expect(find.byType(AboutPage), findsOneWidget);
  });
}