// lib/shared/demo/demo_auth_repository.dart
import '../../core/errors/app_failure.dart';
import '../../core/result.dart';
import '../../features/auth/domain/auth_repository.dart';
import '../../features/auth/domain/user.dart';

/// تنفيذ تجريبي لـ AuthRepository. يستخدم فقط عند DemoMode.
/// البيانات في الذاكرة — لا تحفظ عند إغلاق التطبيق.
///
/// الحساب التجريبي الجاهز:
///   البريد: farmer@suqya.demo
///   كلمة المرور: 12345678
class DemoAuthRepository implements AuthRepository {
  static const String demoEmail = 'farmer@suqya.demo';
  static const String demoPassword = '12345678';
  static const String demoName = 'المزارع التجريبي';

  final Map<String, _DemoAccount> _accounts = {
    demoEmail: _DemoAccount(
      user: const User(
        id: 'demo-user-1',
        name: demoName,
        email: demoEmail,
        emailVerified: true,
      ),
      password: demoPassword,
    ),
  };

  User? _currentUser;

  static const Duration _fakeDelay = Duration(milliseconds: 250);

  @override
  Future<Result<User>> login({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(_fakeDelay);

    final account = _accounts[email.toLowerCase()];
    if (account == null || account.password != password) {
      return const Err(
        AuthFailure('البريد الإلكتروني أو كلمة المرور غير صحيحة'),
      );
    }

    _currentUser = account.user;
    return Ok(account.user);
  }

  @override
  Future<Result<User>> register({
    required String name,
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(_fakeDelay);

    final key = email.toLowerCase();
    if (_accounts.containsKey(key)) {
      return const Err(AuthFailure('البريد الإلكتروني مسجّل مسبقاً'));
    }

    final user = User(
      id: 'user-${DateTime.now().microsecondsSinceEpoch}',
      name: name,
      email: email,
      emailVerified: false,
    );
    _accounts[key] = _DemoAccount(user: user, password: password);
    _currentUser = user;
    return Ok(user);
  }

  @override
  Future<Result<void>> logout() async {
    _currentUser = null;
    return Ok(null);
  }

  @override
  Future<Result<void>> forgotPassword({required String email}) async {
    await Future<void>.delayed(_fakeDelay);
    return Ok(null);
  }

  @override
  Future<Result<void>> resetPassword({
    required String token,
    required String newPassword,
  }) async {
    await Future<void>.delayed(_fakeDelay);
    return Ok(null);
  }

  @override
  Future<Result<User?>> getCurrentUser() async {
    return Ok(_currentUser);
  }

  @override
  Future<Result<User>> updateProfile({required String name}) async {
    final current = _currentUser;
    if (current == null) {
      return const Err(AuthFailure('لا توجد جلسة نشطة'));
    }
    final updated = current.copyWith(name: name);
    final key = current.email.toLowerCase();
    final account = _accounts[key];
    if (account != null) {
      _accounts[key] =
          _DemoAccount(user: updated, password: account.password);
    }
    _currentUser = updated;
    return Ok(updated);
  }

  @override
  Future<Result<void>> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    final current = _currentUser;
    if (current == null) {
      return const Err(AuthFailure('لا توجد جلسة نشطة'));
    }
    final key = current.email.toLowerCase();
    final account = _accounts[key];
    if (account == null || account.password != currentPassword) {
      return const Err(AuthFailure('كلمة المرور الحالية غير صحيحة'));
    }
    _accounts[key] =
        _DemoAccount(user: account.user, password: newPassword);
    return Ok(null);
  }

  @override
  Future<Result<void>> deleteAccount({required String password}) async {
    final current = _currentUser;
    if (current == null) {
      return const Err(AuthFailure('لا توجد جلسة نشطة'));
    }
    final key = current.email.toLowerCase();
    final account = _accounts[key];
    if (account == null || account.password != password) {
      return const Err(AuthFailure('كلمة المرور غير صحيحة'));
    }
    _accounts.remove(key);
    _currentUser = null;
    return Ok(null);
  }

  @override
  Future<Result<void>> verifyEmail({required String token}) async {
    final current = _currentUser;
    if (current == null) {
      return const Err(AuthFailure('لا توجد جلسة نشطة'));
    }
    final updated = current.copyWith(emailVerified: true);
    final key = current.email.toLowerCase();
    final account = _accounts[key];
    if (account != null) {
      _accounts[key] =
          _DemoAccount(user: updated, password: account.password);
    }
    _currentUser = updated;
    return Ok(null);
  }
}

class _DemoAccount {
  final User user;
  final String password;

  const _DemoAccount({required this.user, required this.password});
}