// lib/features/auth/presentation/auth_state.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/auth_providers.dart';
import '../domain/user.dart';

/// حالة المصادقة الحالية (المستخدم المسجَّل أو null).
///
/// المصدر الوحيد للحقيقة في التطبيق عن الجلسة. الراوتر يعتمد عليه.
final authStateProvider =
NotifierProvider<AuthStateNotifier, User?>(AuthStateNotifier.new);

class AuthStateNotifier extends Notifier<User?> {
  @override
  User? build() => null;

  /// بعد نجاح تسجيل الدخول (أو إنشاء الحساب). يُفعّل الجلسة محلياً.
  void signIn(User user) {
    state = user;
  }

  /// خروج + تصفير الحالة.
  Future<void> signOut() async {
    await ref.read(authRepositoryProvider).logout();
    state = null;
  }
}