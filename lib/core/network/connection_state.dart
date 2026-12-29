// lib/core/network/connection_state.dart

/// الحالات المُشتقّة لعرضها في التطبيق (من 3 حالات أساسية).
enum ConnectionStatus {
  /// كل شيء يعمل — الهاتف↔الخادم↔ESP32.
  connected,

  /// الخادم متاح، لكن ESP32 غير متصل بالشبكة.
  deviceOffline,

  /// الهاتف↔ESP32 على الشبكة المحلية، بلا خادم.
  localOnly,

  /// لا اتصال بأي شيء.
  disconnected,

  /// جارٍ إعادة الاتصال بعد انقطاع.
  reconnecting,
}

/// لقطة حالة الاتصال الحالية.
class ConnectionSnapshot {
  final bool serverReachable;
  final bool deviceReachable;
  final bool localDeviceReachable;
  final bool reconnecting;
  final DateTime? lastReadingAt;

  const ConnectionSnapshot({
    required this.serverReachable,
    required this.deviceReachable,
    required this.localDeviceReachable,
    required this.reconnecting,
    this.lastReadingAt,
  });

  /// الحالة الابتدائية: DemoMode — لا خادم، الجهاز المحلي متاح.
  const ConnectionSnapshot.initial()
      : serverReachable = false,
        deviceReachable = false,
        localDeviceReachable = true,
        reconnecting = false,
        lastReadingAt = null;

  ConnectionStatus get status {
    if (reconnecting) return ConnectionStatus.reconnecting;
    if (serverReachable && deviceReachable) return ConnectionStatus.connected;
    if (serverReachable && !deviceReachable) {
      return ConnectionStatus.deviceOffline;
    }
    if (!serverReachable && localDeviceReachable) {
      return ConnectionStatus.localOnly;
    }
    return ConnectionStatus.disconnected;
  }

  /// هل قراءة الحاليّة «حديثة»؟ (عتبة 30 ثانية).
  bool get isReadingFresh {
    if (lastReadingAt == null) return false;
    return DateTime.now().toUtc().difference(lastReadingAt!) <
        const Duration(seconds: 30);
  }

  ConnectionSnapshot copyWith({
    bool? serverReachable,
    bool? deviceReachable,
    bool? localDeviceReachable,
    bool? reconnecting,
    DateTime? lastReadingAt,
    bool clearLastReadingAt = false,
  }) {
    return ConnectionSnapshot(
      serverReachable: serverReachable ?? this.serverReachable,
      deviceReachable: deviceReachable ?? this.deviceReachable,
      localDeviceReachable: localDeviceReachable ?? this.localDeviceReachable,
      reconnecting: reconnecting ?? this.reconnecting,
      lastReadingAt: clearLastReadingAt
          ? null
          : (lastReadingAt ?? this.lastReadingAt),
    );
  }
}