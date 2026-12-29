// lib/core/network/live/live_bridge.dart
import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../notifications/notifications_providers.dart';
import '../../storage/database_provider.dart';
import '../connection_manager.dart';
import 'live_client.dart';
import 'live_dispatcher.dart';
import 'live_message.dart';

class LiveBridge {
  final LiveClient client;
  final ConnectionManager connectionManager;
  final Ref _ref;

  StreamSubscription<LiveConnectionState>? _stateSub;
  StreamSubscription<LiveMessage>? _msgSub;
  bool _started = false;

  LiveBridge(this.client, this.connectionManager, this._ref);

  bool get isStarted => _started;

  void start() {
    if (_started) return;
    _started = true;
    _stateSub = client.stateChanges.listen(_onStateChange);
    _msgSub = client.messages.listen(_onMessage);
    client.connect();
  }

  Future<void> stop() async {
    await client.disconnect();
    await _stateSub?.cancel();
    await _msgSub?.cancel();
    _stateSub = null;
    _msgSub = null;
    _started = false;
  }

  void _onStateChange(LiveConnectionState state) {
    switch (state) {
      case LiveConnectionState.connected:
        connectionManager.setServerReachable(true);
        connectionManager.setDeviceReachable(true);
        connectionManager.setReconnecting(false);
        break;
      case LiveConnectionState.reconnecting:
        connectionManager.setServerReachable(false);
        connectionManager.setDeviceReachable(false);
        connectionManager.setReconnecting(true);
        break;
      case LiveConnectionState.connecting:
        connectionManager.setReconnecting(true);
        break;
      case LiveConnectionState.disconnected:
        connectionManager.setServerReachable(false);
        connectionManager.setDeviceReachable(false);
        connectionManager.setReconnecting(false);
        break;
    }
  }

  Future<void> _onMessage(LiveMessage msg) async {
    connectionManager.markReadingAt(msg.timestamp);
    try {
      final db = await _ref.read(appDatabaseProvider.future);
      final notifications = _ref.read(devNotificationServiceProvider);
      await LiveDispatcher(db, notifications: notifications).dispatch(msg);
    } catch (_) {
      // تُبتلع أخطاء التوزيع.
    }
  }

  void dispose() {
    _stateSub?.cancel();
    _msgSub?.cancel();
    _stateSub = null;
    _msgSub = null;
  }
}