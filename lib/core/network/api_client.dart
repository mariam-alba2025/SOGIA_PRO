// lib/core/network/api_client.dart
import 'package:dio/dio.dart';

import '../errors/app_failure.dart';
import '../errors/failure_mapper.dart';
import '../result.dart';

/// غلاف رقيق حول Dio — يرجع Result ويحوّل الأخطاء إلى AppFailure.
class ApiClient {
  final Dio _dio;
  ApiClient(this._dio);

  Future<Result<dynamic>> get(
      String path, {
        Map<String, dynamic>? query,
        Map<String, String>? headers,
      }) =>
      _send(() => _dio.get<dynamic>(
        path,
        queryParameters: query,
        options: Options(headers: headers),
      ));

  Future<Result<dynamic>> post(
      String path, {
        Object? body,
        Map<String, dynamic>? query,
        Map<String, String>? headers,
      }) =>
      _send(() => _dio.post<dynamic>(
        path,
        data: body,
        queryParameters: query,
        options: Options(headers: headers),
      ));

  Future<Result<dynamic>> patch(
      String path, {
        Object? body,
        Map<String, dynamic>? query,
        Map<String, String>? headers,
      }) =>
      _send(() => _dio.patch<dynamic>(
        path,
        data: body,
        queryParameters: query,
        options: Options(headers: headers),
      ));

  Future<Result<dynamic>> delete(
      String path, {
        Map<String, dynamic>? query,
        Map<String, String>? headers,
      }) =>
      _send(() => _dio.delete<dynamic>(
        path,
        queryParameters: query,
        options: Options(headers: headers),
      ));

  Future<Result<dynamic>> _send(
      Future<Response<dynamic>> Function() call,
      ) async {
    try {
      final response = await call();
      return Ok(response.data);
    } on DioException catch (e) {
      return Err(mapDioException(e));
    } catch (e) {
      return Err(NetworkFailure('خطأ غير متوقع: $e'));
    }
  }
}