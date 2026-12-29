// lib/features/auth/domain/auth_validators.dart

/// تحقق من مدخلات المصادقة. يرجع null عند النجاح أو رسالة خطأ عربية.
class AuthValidators {
  AuthValidators._();

  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  static const int _minPasswordLength = 8;
  static const int _minNameLength = 2;

  static String? email(String? value) {
    final v = (value ?? '').trim();
    if (v.isEmpty) return 'البريد الإلكتروني مطلوب';
    if (!_emailRegex.hasMatch(v)) return 'البريد الإلكتروني غير صحيح';
    return null;
  }

  static String? password(String? value) {
    final v = value ?? '';
    if (v.isEmpty) return 'كلمة المرور مطلوبة';
    if (v.length < _minPasswordLength) {
      return 'كلمة المرور يجب أن تكون $_minPasswordLength أحرف على الأقل';
    }
    return null;
  }

  static String? name(String? value) {
    final v = (value ?? '').trim();
    if (v.isEmpty) return 'الاسم مطلوب';
    if (v.length < _minNameLength) {
      return 'الاسم يجب أن يكون $_minNameLength أحرف على الأقل';
    }
    return null;
  }

  static String? confirmPassword(String? value, String original) {
    final v = value ?? '';
    if (v.isEmpty) return 'تأكيد كلمة المرور مطلوب';
    if (v != original) return 'كلمتا المرور غير متطابقتين';
    return null;
  }
}