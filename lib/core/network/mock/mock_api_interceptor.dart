 // lib/core/network/mock/mock_api_interceptor.dart
import 'package:dio/dio.dart';

import '../../../shared/demo/demo_alerts_data.dart';
import '../../../shared/demo/demo_zone_data.dart';
import '../api_endpoints.dart';
import 'mock_server_state.dart';

class MockApiInterceptor extends Interceptor {
final MockServerState state;
MockApiInterceptor(this.state);

@override
Future<void> onRequest(
RequestOptions options,
RequestInterceptorHandler handler,
) async {
if (state.latency > Duration.zero) {
await Future<void>.delayed(state.latency);
}

if (!state.online) {
handler.reject(DioException(
requestOptions: options,
type: DioExceptionType.connectionError,
error: 'offline',
));
return;
}

try {
await _route(options, handler);
} catch (e) {
handler.reject(DioException(
requestOptions: options,
type: DioExceptionType.unknown,
error: '$e',
));
}
}

Future<void> _route(
RequestOptions options,
RequestInterceptorHandler handler,
) async {
final method = options.method.toUpperCase();
final path = options.path;

// ── Public ────────────────────────────────────────
if (method == 'POST' && path == ApiEndpoints.authLogin) {
return _login(options, handler);
}
if (method == 'POST' && path == ApiEndpoints.authRegister) {
return _register(options, handler);
}
if (method == 'POST' && path == ApiEndpoints.authRefresh) {
return _refresh(options, handler);
}
if (method == 'POST' && path == ApiEndpoints.authForgotPassword) {
return _ok(handler, options, 202, {});
}
if (method == 'POST' && path == ApiEndpoints.authResetPassword) {
return _ok(handler, options, 204, null);
}

// ── Protected ─────────────────────────────────────
final user = _requireAuth(options);
if (user == null) {
return _err(handler, options, 401, 'unauthorized', 'مطلوب تسجيل الدخول');
}

if (method == 'GET' && path == ApiEndpoints.profile) {
return _ok(handler, options, 200, _userDto(user));
}
if (method == 'GET' && path == ApiEndpoints.zones) {
return _ok(handler, options, 200, _zonesList());
}
if (method == 'GET' && path == ApiEndpoints.alerts) {
return _ok(handler, options, 200, {'items': _alertsList()});
}
if (method == 'POST' && path == ApiEndpoints.controlsCommands) {
return _createCommand(options, handler, user);
}
if (method == 'GET' &&
path.startsWith('${ApiEndpoints.controlsCommands}/')) {
final id = path.substring(ApiEndpoints.controlsCommands.length + 1);
final cmd = state.commandById(id);
if (cmd == null) {
return _err(handler, options, 404, 'not_found', 'الأمر غير موجود');
}
return _ok(handler, options, 200, cmd);
}

return _err(handler, options, 404, 'not_found', 'المسار غير موجود: $path');
}

MockAccount? _requireAuth(RequestOptions options) {
// DemoMode: allowAnonymous bypass.
if (state.allowAnonymous) {
return state.accountByEmail('farmer@suqya.demo');
}
final auth = options.headers['Authorization'];
if (auth is! String || !auth.startsWith('Bearer ')) return null;
final token = auth.substring('Bearer '.length);
return state.accountByAccessToken(token);
}

void _login(RequestOptions options, RequestInterceptorHandler handler) {
final body = (options.data as Map?)?.cast<String, dynamic>() ?? {};
final email = (body['email'] as String?)?.toLowerCase() ?? '';
final password = body['password'] as String? ?? '';

final account = state.accountByEmail(email);
if (account == null || account.password != password) {
return _err(handler, options, 401, 'invalid_credentials',
'البريد الإلكتروني أو كلمة المرور غير صحيحة');
}

final at = state.nextAccessToken();
final rt = state.nextRefreshToken();
state.registerAccessToken(at, account.id);
state.registerRefreshToken(rt, account.id);
 return _ok(handler, options, 200, {
'access_token': at,
'refresh_token': rt,
'expires_in': 3600,
'user': _userDto(account),
});
}

void _register(RequestOptions options, RequestInterceptorHandler handler) {
final body = (options.data as Map?)?.cast<String, dynamic>() ?? {};
final email = (body['email'] as String?)?.toLowerCase() ?? '';
final name = body['name'] as String? ?? '';
final password = body['password'] as String? ?? '';

if (state.accountByEmail(email) != null) {
return _err(handler, options, 409, 'email_exists',
'البريد الإلكتروني مسجّل مسبقاً');
}

final account = MockAccount(
id: state.nextUserId(),
name: name,
email: email,
password: password,
emailVerified: false,
);
state.putAccount(account);

return _ok(handler, options, 201, {
'user_id': account.id,
'email_verification_required': true,
});
}

void _refresh(RequestOptions options, RequestInterceptorHandler handler) {
final body = (options.data as Map?)?.cast<String, dynamic>() ?? {};
final rt = body['refresh_token'] as String? ?? '';
final account = state.accountByRefreshToken(rt);
if (account == null) {
return _err(handler, options, 401, 'invalid_refresh',
'رمز التحديث غير صالح');
}
final at = state.nextAccessToken();
state.registerAccessToken(at, account.id);
return _ok(handler, options, 200, {
'access_token': at,
'expires_in': 3600,
});
}

void _createCommand(
RequestOptions options,
RequestInterceptorHandler handler,
MockAccount user,
) {
final body = (options.data as Map?)?.cast<String, dynamic>() ?? {};
final id = body['command_id'] as String? ?? state.nextCommandId();

state.putCommand(id, {
'command_id': id,
'status': 'executed',
'reason': null,
'acked_at': DateTime.now().toUtc().toIso8601String(),
});

return _ok(handler, options, 202, {
'command_id': id,
'status': 'sent',
});
}

Map<String, dynamic> _userDto(MockAccount a) => {
'id': a.id,
'name': a.name,
'email': a.email,
'email_verified': a.emailVerified,
};

List<Map<String, dynamic>> _zonesList() {
const ids = ['zone_1', 'zone_2', 'zone_3', 'zone_4'];
final now = DateTime.now().toUtc().toIso8601String();
final list = <Map<String, dynamic>>[];
for (final id in ids) {
final d = demoZoneDetailFor(id);
if (d == null) continue;
list.add({
'zone_id': id,
'display_name': d.displayName,
'moisture_start': d.moistureStart,
'moisture_stop': d.moistureStop,
'mode': 'auto',
'valve_state': 'unknown',
'pump_state': d.pumpState == 'تعمل الآن' ? 'running' : 'stopped',
'last_reading_at': now,
});
}
return list;
}

List<Map<String, dynamic>> _alertsList() {
final alerts = demoAlerts();
return alerts
    .map((a) => {
'id': a.id,
'code': a.code,
'severity': a.severity.name,
'zone_id': a.zoneId,
'title': a.title,
'description': a.description,
'cause': a.cause,
'suggested_action': a.suggestedAction,
'created_at': a.createdAt.toUtc().toIso8601String(),
'last_seen_at': a.lastSeenAt.toUtc().toIso8601String(),
'repeat_count': a.repeatCount,
'review_status': a.reviewStatus.name,
'resolve_status': a.resolveStatus.name,
})
    .toList();
}

void _ok(
RequestInterceptorHandler handler,
RequestOptions options,
int status,
dynamic data,
) {
handler.resolve(Response(
requestOptions: options,
statusCode: status,
data: data,
));
}
 void _err(
RequestInterceptorHandler handler,
RequestOptions options,
int status,
String code,
String message,
) {
handler.reject(DioException(
requestOptions: options,
type: DioExceptionType.badResponse,
response: Response(
requestOptions: options,
statusCode: status,
data: {'code': code, 'message': message},
),
));
}
}