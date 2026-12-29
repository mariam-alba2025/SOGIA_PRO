// test/widget/auth_flow_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pro_sogia/app/app.dart';
import 'package:pro_sogia/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:pro_sogia/features/auth/presentation/pages/login_page.dart';
import 'package:pro_sogia/features/auth/presentation/pages/profile_page.dart';
import 'package:pro_sogia/features/auth/presentation/pages/register_page.dart';
import 'package:pro_sogia/features/dashboard/presentation/pages/dashboard_page.dart';
import '../helpers/test_overrides.dart';

Future<void> _pumpApp(WidgetTester tester) async {
  await tester.pumpWidget(ProviderScope(
    overrides: testOverrides(),
    child: const SuqyaApp(),
  ));
  await tester.pump();
}

Future<void> _submitLogin(
    WidgetTester tester, {
      required String email,
      required String password,
    }) async {
  await tester.enterText(find.byType(TextFormField).at(0), email);
  await tester.enterText(find.byType(TextFormField).at(1), password);
  await tester.tap(find.widgetWithText(ElevatedButton, 'تسجيل الدخول'));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 300));
  await tester.pumpAndSettle();
}

void main() {
  group('Login — validation', () {
    testWidgets('shows validation errors when fields are empty',
            (tester) async {
          await _pumpApp(tester);
          await tester.tap(find.widgetWithText(ElevatedButton, 'تسجيل الدخول'));
          await tester.pump();

          expect(find.text('البريد الإلكتروني مطلوب'), findsOneWidget);
          expect(find.text('كلمة المرور مطلوبة'), findsOneWidget);
          expect(find.byType(LoginPage), findsOneWidget);
        });

    testWidgets('shows error for wrong credentials', (tester) async {
      await _pumpApp(tester);
      await _submitLogin(
        tester,
        email: 'wrong@example.com',
        password: 'wrongpassword',
      );

      expect(
        find.text('البريد الإلكتروني أو كلمة المرور غير صحيحة'),
        findsOneWidget,
      );
      expect(find.byType(LoginPage), findsOneWidget);
    });
  });

  group('Login — navigation', () {
    testWidgets('navigates to dashboard with correct credentials',
            (tester) async {
          await _pumpApp(tester);
          await _submitLogin(
            tester,
            email: 'farmer@suqya.demo',
            password: '12345678',
          );

          expect(find.byType(DashboardPage), findsOneWidget);
          expect(find.byType(LoginPage), findsNothing);
        });

    testWidgets('navigates to register page', (tester) async {
      await _pumpApp(tester);
      await tester.tap(find.text('ليس لديك حساب؟ أنشئ حساباً'));
      await tester.pumpAndSettle();

      expect(find.byType(RegisterPage), findsOneWidget);
    });

    testWidgets('navigates to forgot password page', (tester) async {
      await _pumpApp(tester);
      await tester.tap(find.text('نسيت كلمة المرور؟'));
      await tester.pumpAndSettle();

      expect(find.byType(ForgotPasswordPage), findsOneWidget);
    });
  });

  group('Logout', () {
    testWidgets('logout from profile tab returns to login', (tester) async {
      await _pumpApp(tester);
      await _submitLogin(
        tester,
        email: 'farmer@suqya.demo',
        password: '12345678',
      );
      expect(find.byType(DashboardPage), findsOneWidget);

      // Switch to profile tab (last tab in bottom navigation)
      await tester.tap(find.text('الحساب'));
      await tester.pumpAndSettle();

      expect(find.byType(ProfilePage), findsOneWidget);

      // Tap logout list tile
      await tester.tap(find.text('تسجيل الخروج'));
      await tester.pumpAndSettle();

      // Confirm dialog
      await tester.tap(find.widgetWithText(ElevatedButton, 'تسجيل الخروج'));
      await tester.pumpAndSettle();

      expect(find.byType(LoginPage), findsOneWidget);
    });
  });
}