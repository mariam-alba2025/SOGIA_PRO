// lib/core/network/mock/mock_server_state.dart

/// حساب داخل السيرفر الوهمي.
class MockAccount {
  String id;
  String name;
  String email;
  String password;
  bool emailVerified;
  String? deviceId;
  String? deviceName;

  MockAccount({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    this.emailVerified = true,
    this.deviceId,
    this.deviceName,
  });
}

class MockServerState {
  bool online = true;
  Duration latency = const Duration(milliseconds: 100);

  /// DemoMode: يسمح بكل الطلبات بدون Authorization header (يفترض demo user).
  /// للإنتاج: false (المصادقة الكاملة مطلوبة).
  bool allowAnonymous = false;

  final Map<String, MockAccount> _accountsByEmail = {};
  final Map<String, String> _accessTokens = {};
  final Map<String, String> _refreshTokens = {};
  final Map<String, Map<String, dynamic>> _commands = {};

  int _counter = 0;

  MockServerState({bool seedDemo = true}) {
    if (seedDemo) _seed();
  }

  void _seed() {
    _accountsByEmail['farmer@suqya.demo'] = MockAccount(
      id: 'mock-user-1',
      name: 'المزارع التجريبي',
      email: 'farmer@suqya.demo',
      password: '12345678',
    );
  }

  String _genId(String prefix) {
    _counter++;
    return '${prefix}_${DateTime.now().microsecondsSinceEpoch}_$_counter';
  }

  String nextUserId() => _genId('user');
  String nextAccessToken() => _genId('atk');
  String nextRefreshToken() => _genId('rtk');
  String nextCommandId() => _genId('cmd');

  MockAccount? accountByEmail(String email) =>
      _accountsByEmail[email.toLowerCase()];

  MockAccount? accountById(String id) {
    for (final a in _accountsByEmail.values) {
      if (a.id == id) return a;
    }
    return null;
  }

  void putAccount(MockAccount a) => _accountsByEmail[a.email.toLowerCase()] = a;
  void removeAccount(String email) => _accountsByEmail.remove(email.toLowerCase());

  void registerAccessToken(String token, String userId) =>
      _accessTokens[token] = userId;
  void registerRefreshToken(String token, String userId) =>
      _refreshTokens[token] = userId;

  MockAccount? accountByAccessToken(String token) {
    final userId = _accessTokens[token];
    if (userId == null) return null;
    return accountById(userId);
  }

  MockAccount? accountByRefreshToken(String token) {
    final userId = _refreshTokens[token];
    if (userId == null) return null;
    return accountById(userId);
  }

  void revokeAccessToken(String token) => _accessTokens.remove(token);

  void putCommand(String id, Map<String, dynamic> cmd) => _commands[id] = cmd;
  Map<String, dynamic>? commandById(String id) => _commands[id];
}