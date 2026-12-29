// lib/features/auth/domain/auth_repository.dart
import '../../../core/result.dart';
import 'user.dart';

/// عقد مصادقة المستخدم.
///
/// التنفيذ الفعلي (API) يأتي في مرحلة لاحقة. الآن نعتمد Mock في DemoMode.
abstract class AuthRepository {
  /// دخول. عند النجاح: يُخزَّن الرمز في Secure Storage ويُعاد المستخدم.
  Future<Result<User>> login({
    required String email,
    required String password,
  });

  /// إنشاء حساب. يُنشئ الحساب في حالة "لم يتم التحقق من البريد بعد".
  Future<Result<User>> register({
    required String name,
    required String email,
    required String password,
  });

  /// تسجيل خروج + مسح الرموز.
  Future<Result<void>> logout();

  /// استعادة كلمة المرور: يُرسل بريداً برابط أو رمز.
  Future<Result<void>> forgotPassword({required String email});

  /// إعادة تعيين كلمة المرور بالرمز.
  Future<Result<void>> resetPassword({
    required String token,
    required String newPassword,
  });

  /// المستخدم الحالي من الجلسة المحفوظة (أو null إن لم توجد جلسة).
  Future<Result<User?>> getCurrentUser();

  /// تحديث الاسم الظاهر.
  Future<Result<User>> updateProfile({required String name});

  /// تغيير كلمة المرور (يتطلب كلمة المرور الحالية).
  Future<Result<void>> changePassword({
    required String currentPassword,
    required String newPassword,
  });

  /// حذف الحساب (يتطلب كلمة المرور للتأكيد).
  Future<Result<void>> deleteAccount({required String password});

  /// التحقق من البريد برمز.
  Future<Result<void>> verifyEmail({required String token});
}