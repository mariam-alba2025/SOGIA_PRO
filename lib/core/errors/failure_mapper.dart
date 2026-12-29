// lib/core/errors/failure_mapper.dart
import 'package:dio/dio.dart';

import 'app_failure.dart';

/// يحوّل DioException إلى AppFailure حسب الحالة.
AppFailure mapDioException(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.transformTimeout:
      return const NetworkFailure('انتهت مهلة الاتصال');
    case DioExceptionType.connectionError:
      return const NetworkFailure('لا يوجد اتصال بالخادم');
    case DioExceptionType.cancel:
      return const NetworkFailure('تم إلغاء الطلب');
    case DioExceptionType.badCertificate:
      return const NetworkFailure('شهادة الخادم غير موثوقة');
    case DioExceptionType.badResponse:
      return _fromResponse(e);
    case DioExceptionType.unknown:
      return NetworkFailure('خطأ شبكي: ${e.message ?? "غير معروف"}');
  }
}

AppFailure _fromResponse(DioException e) {
  final status = e.response?.statusCode ?? 0;
  final data = e.response?.data;
  String? msg;
  if (data is Map && data['message'] is String) {
    msg = data['message'] as String;
  }
  if (status == 400) return ValidationFailure(msg ?? 'طلب غير صالح');
  if (status == 401 || status == 403) return AuthFailure(msg ?? 'غير مصرح');
  if (status == 404) {
    return NetworkFailure(msg ?? 'العنصر غير موجود', statusCode: 404);
  }
  if (status == 409) return ValidationFailure(msg ?? 'تعارض');
  if (status >= 500) {
    return NetworkFailure(msg ?? 'خطأ في الخادم ($status)', statusCode: status);
  }
  return NetworkFailure(msg ?? 'فشل الطلب', statusCode: status);
}