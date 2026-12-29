// lib/core/errors/app_failure.dart

/// تصنيف أخطاء التطبيق. message عربية موجّهة للمستخدم.
///
/// التفاصيل التقنية تُحفظ في الحقول المخصّصة لكل نوع عند الحاجة.
sealed class AppFailure {
  final String message;
  const AppFailure(this.message);
}

/// فشل شبكي (Dio أو WebSocket). يُنشأ في طبقة Data (المرحلة 10).
final class NetworkFailure extends AppFailure {
  final int? statusCode;
  const NetworkFailure(super.message, {this.statusCode});
}

/// فشل في قاعدة البيانات المحلية أو التخزين.
final class StorageFailure extends AppFailure {
  const StorageFailure(super.message);
}

/// فشل تحقق من مدخلات (مثل حدّا الرطوبة، بريد غير صالح).
final class ValidationFailure extends AppFailure {
  const ValidationFailure(super.message);
}

/// فشل مصادقة (توكن منتهٍ، بيانات دخول خاطئة).
final class AuthFailure extends AppFailure {
  const AuthFailure(super.message);
}

/// فشل غير مصنّف.
final class UnknownFailure extends AppFailure {
  const UnknownFailure(super.message);
}