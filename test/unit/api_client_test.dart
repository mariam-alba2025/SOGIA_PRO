 // test/unit/api_client_test.dart
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pro_sogia/core/errors/app_failure.dart';
import 'package:pro_sogia/core/network/api_client.dart';
import 'package:pro_sogia/core/network/api_endpoints.dart';
import 'package:pro_sogia/core/network/mock/mock_api_interceptor.dart';
import 'package:pro_sogia/core/network/mock/mock_server_state.dart';
import 'package:pro_sogia/core/result.dart';

ApiClient _buildClient(MockServerState state) {
state.latency = Duration.zero;
final dio = Dio(BaseOptions(baseUrl: 'https://mock.suqya.local'));
dio.interceptors.add(MockApiInterceptor(state));
return ApiClient(dio);
}

void main() {
late MockServerState state;
late ApiClient client;

setUp(() {
state = MockServerState();
client = _buildClient(state);
});

group('ApiClient — happy path', () {
test('POST /auth/login returns tokens + user', () async {
final r = await client.post(
ApiEndpoints.authLogin,
body: {'email': 'farmer@suqya.demo', 'password': '12345678'},
);
expect(r, isA<Ok>());
final data = (r as Ok).value as Map<String, dynamic>;
expect(data['access_token'], isA<String>());
expect(data['user']['email'], 'farmer@suqya.demo');
});

test('GET /zones with token returns 4 zones', () async {
final login = await client.post(
ApiEndpoints.authLogin,
body: {'email': 'farmer@suqya.demo', 'password': '12345678'},
);
final token = (login as Ok).value['access_token'] as String;

final zones = await client.get(
ApiEndpoints.zones,
headers: {'Authorization': 'Bearer $token'},
);
expect(zones, isA<Ok>());
final list = (zones as Ok).value as List;
expect(list.length, 4);
});

test('GET /alerts returns wrapped list', () async {
final login = await client.post(
ApiEndpoints.authLogin,
body: {'email': 'farmer@suqya.demo', 'password': '12345678'},
);
final token = (login as Ok).value['access_token'] as String;

final alerts = await client.get(
ApiEndpoints.alerts,
headers: {'Authorization': 'Bearer $token'},
);
expect(alerts, isA<Ok>());
final data = (alerts as Ok).value as Map<String, dynamic>;
expect(data['items'], isA<List>());
expect((data['items'] as List).isNotEmpty, isTrue);
});
});

group('ApiClient — errors', () {
test('offline → NetworkFailure', () async {
state.online = false;
final r = await client.get(ApiEndpoints.zones);
expect(r, isA<Err>());
expect((r as Err).failure, isA<NetworkFailure>());
});

test('401 on protected endpoint (no token) → AuthFailure', () async {
final r = await client.get(ApiEndpoints.profile);
expect(r, isA<Err>());
expect((r as Err).failure, isA<AuthFailure>());
});

test('401 on bad credentials → AuthFailure', () async {
final r = await client.post(
ApiEndpoints.authLogin,
body: {'email': 'farmer@suqya.demo', 'password': 'wrong'},
);
expect(r, isA<Err>());
expect((r as Err).failure, isA<AuthFailure>());
});

test('409 on duplicate register → ValidationFailure', () async {
final r = await client.post(
ApiEndpoints.authRegister,
body: {
'name': 'x',
'email': 'farmer@suqya.demo',
'password': '12345678',
},
);
expect(r, isA<Err>());
expect((r as Err).failure, isA<ValidationFailure>());
});

test('404 on unknown path (authenticated) → NetworkFailure (404)',
() async {
final login = await client.post(
ApiEndpoints.authLogin,
body: {'email': 'farmer@suqya.demo', 'password': '12345678'},
);
final token = (login as Ok).value['access_token'] as String;
 final r = await client.get(
'/does-not-exist',
headers: {'Authorization': 'Bearer $token'},
);
expect(r, isA<Err>());
final f = (r as Err).failure;
expect(f, isA<NetworkFailure>());
expect((f as NetworkFailure).statusCode, 404);
});
});
}