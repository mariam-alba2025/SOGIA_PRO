// lib/core/network/api_providers.dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'api_client.dart';
import 'mock/mock_api_interceptor.dart';
import 'mock/mock_server_state.dart';

/// حالة السيرفر الوهمي.
///
/// allowAnonymous = true في DemoMode — يسمح للـ ApiClient بالطلبات بدون
/// توكن (يفترض demo user). عند التحول للخادم الحقيقي: أزل هذا السطر.
final mockServerStateProvider = Provider<MockServerState>((ref) {
  return MockServerState()..allowAnonymous = true;
});

final apiDioProvider = Provider<Dio>((ref) {
  final dio = Dio(BaseOptions(
    baseUrl: 'https://mock.suqya.local',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ));
  dio.interceptors.add(MockApiInterceptor(ref.watch(mockServerStateProvider)));
  ref.onDispose(dio.close);
  return dio;
});

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(ref.watch(apiDioProvider));
});