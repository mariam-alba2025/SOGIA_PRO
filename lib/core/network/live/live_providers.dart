// lib/core/network/live/live_providers.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../connection_manager.dart';
import 'live_bridge.dart';
import 'live_client.dart';
import 'mock_live_client.dart';

/// عميل البث الحي (Mock حالياً — WsLiveClient لاحقاً).
final liveClientProvider = Provider<LiveClient>((ref) {
  final client = MockLiveClient();
  ref.onDispose(client.dispose);
  return client;
});

/// جسر الاتصال — يربط LiveClient بـ ConnectionManager + LiveDispatcher.
///
/// لا يتصل تلقائياً — bridge.start() صريحة. الربط التلقائي في 10.5+.
final liveBridgeProvider = Provider<LiveBridge>((ref) {
  final bridge = LiveBridge(
    ref.watch(liveClientProvider),
    ref.watch(connectionManagerProvider.notifier),
    ref,
  );
  ref.onDispose(bridge.dispose);
  return bridge;
});