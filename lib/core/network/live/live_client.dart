// lib/core/network/live/live_client.dart
import 'live_message.dart';

/// حالة الاتصال الحي (WebSocket).
enum LiveConnectionState {
  disconnected,
  connecting,
  connected,
  reconnecting,
}

/// عقد البث الحي. التنفيذ الحقيقي (WsLiveClient) يأتي لاحقاً —
/// حالياً MockLiveClient للاختبار والتطوير.
abstract class LiveClient {
  Stream<LiveMessage> get messages;
  Stream<LiveConnectionState> get stateChanges;
  LiveConnectionState get currentState;

  Future<void> connect();
  Future<void> disconnect();
}