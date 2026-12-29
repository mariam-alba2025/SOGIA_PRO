// test/unit/mock_api_interceptor_test.dart
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pro_sogia/core/network/api_endpoints.dart';
import 'package:pro_sogia/core/network/mock/mock_api_interceptor.dart';
import 'package:pro_sogia/core/network/mock/mock_server_state.dart';

Dio _buildDio(MockServerState state) {
  state.latency = Duration.zero;
  final dio = Dio(BaseOptions(baseUrl: 'https://mock.suqya.local'));
  dio.interceptors.add(MockApiInterceptor(state));
  return dio;
}

void main() {
  group('MockAuth', () {
    test('login OK', () async {
      final state = MockServerState();
      final dio = _buildDio(state);
      final r = await dio.post(ApiEndpoints.authLogin, data: {
        'email': 'farmer@suqya.demo',
        'password': '12345678',
      });
      expect(r.statusCode, 200);
      expect(r.data['access_token'], isA<String>());
    });

    test('register new email → 201', () async {
      final state = MockServerState();
      final dio = _buildDio(state);
      final r = await dio.post(ApiEndpoints.authRegister, data: {
        'name': 'X',
        'email': 'new@example.com',
        'password': '12345678',
      });
      expect(r.statusCode, 201);
      expect(state.accountByEmail('new@example.com'), isNotNull);
    });

    test('refresh with valid token → 200', () async {
      final state = MockServerState();
      final dio = _buildDio(state);
      final login = await dio.post(ApiEndpoints.authLogin, data: {
        'email': 'farmer@suqya.demo',
        'password': '12345678',
      });
      final rt = login.data['refresh_token'] as String;
      final r = await dio.post(ApiEndpoints.authRefresh, data: {
        'refresh_token': rt,
      });
      expect(r.statusCode, 200);
    });
  });

  group('MockControls', () {
    test('POST /controls/commands returns accepted id', () async {
      final state = MockServerState();
      final dio = _buildDio(state);
      final login = await dio.post(ApiEndpoints.authLogin, data: {
        'email': 'farmer@suqya.demo',
        'password': '12345678',
      });
      final token = login.data['access_token'] as String;

      final r = await dio.post(
        ApiEndpoints.controlsCommands,
        data: {
          'command_id': 'cmd-1',
          'type': 'start_irrigation',
          'zone_id': 'zone_1',
        },
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      expect(r.statusCode, 202);
      expect(r.data['command_id'], 'cmd-1');
      expect(r.data['status'], 'sent');

      // Subsequent GET returns executed.
      final g = await dio.get(
        ApiEndpoints.commandById('cmd-1'),
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      expect(g.data['status'], 'executed');
    });
  });
}