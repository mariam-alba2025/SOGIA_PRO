// lib/core/network/live/mock_live_client.dart
import 'dart:async';

import 'live_client.dart';
import 'live_message.dart';

/// تنفيذ تجريبي للبث الحي — يحاكي دورة الاتصال + إعادة الاتصال.
/// لا يستخدم شبكة فعلية. مفيد للاختبارات + DemoMode.
class MockLiveClient implements LiveClient {
  final StreamController<LiveMessage> _msgCtrl =
  StreamController<LiveMessage>.broadcast();
  final StreamController<LiveConnectionState> _stateCtrl =
  StreamController<LiveConnectionState>.broadcast();

  LiveConnectionState _state = LiveConnectionState.disconnected;
  Timer? _reconnectTimer;
  bool _simulatedOnline = true;
  bool _shouldReconnect = false;
  bool _disposed = false;

  /// تأخير محاكاة الاتصال (صفر في الاختبارات).
  Duration connectionDelay = const Duration(milliseconds: 200);

  /// فترة إعادة المحاولة عند الانقطاع.
  Duration reconnectDelay = const Duration(milliseconds: 1500);

  @override
  Stream<LiveMessage> get messages => _msgCtrl.stream;

  @override
  Stream<LiveConnectionState> get stateChanges => _stateCtrl.stream;

  @override
  LiveConnectionState get currentState => _state;

  void _setState(LiveConnectionState s) {
    if (_disposed) return;
    _state = s;
    if (s == LiveConnectionState.connected ||
        s == LiveConnectionState.disconnected) {
      _reconnectTimer?.cancel();
      _reconnectTimer = null;
    }
    if (!_stateCtrl.isClosed) _stateCtrl.add(s);
  }

  @override
  Future<void> connect() async {
    if (_disposed) return;
    if (_state == LiveConnectionState.connected ||
        _state == LiveConnectionState.connecting) {
      return;
    }
    _setState(LiveConnectionState.connecting);
    if (connectionDelay > Duration.zero) {
      await Future<void>.delayed(connectionDelay);
    }
    if (_disposed || _state != LiveConnectionState.connecting) return;
    _shouldReconnect = true;
    if (_simulatedOnline) {
      _setState(LiveConnectionState.connected);
    } else {
      _setState(LiveConnectionState.reconnecting);
      _scheduleReconnect();
    }
  }

  @override
  Future<void> disconnect() async {
    if (_disposed) return;
    _shouldReconnect = false;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    _setState(LiveConnectionState.disconnected);
  }

  /// Simulate network loss (test hook).
  void simulateOffline() {
    if (_disposed) return;
    _simulatedOnline = false;
    if (_state == LiveConnectionState.connected) {
      _setState(LiveConnectionState.reconnecting);
      _scheduleReconnect();
    }
  }

  /// Simulate network restoration (test hook).
  void simulateOnline() {
    if (_disposed) return;
    _simulatedOnline = true;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    if (_state == LiveConnectionState.reconnecting) {
      _attemptReconnect();
    }
  }

  void _scheduleReconnect() {
    if (!_shouldReconnect || _disposed) return;
    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(reconnectDelay, () {
      if (_disposed) return;
      if (_state == LiveConnectionState.reconnecting) {
        _attemptReconnect();
      }
    });
  }

  void _attemptReconnect() {
    if (_disposed) return;
    if (_simulatedOnline) {
      _setState(LiveConnectionState.connected);
    } else {
      _scheduleReconnect();
    }
  }

  /// Test hook: emit a message (only when connected).
  void emit(LiveMessage msg) {
    if (_disposed) return;
    if (_state == LiveConnectionState.connected && !_msgCtrl.isClosed) {
      _msgCtrl.add(msg);
    }
  }

  /// يُستدعى من ref.onDispose عند تفكيك Provider.
  void dispose() {
    _disposed = true;
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
    _shouldReconnect = false;
    if (!_msgCtrl.isClosed) _msgCtrl.close();
    if (!_stateCtrl.isClosed) _stateCtrl.close();
  }
}