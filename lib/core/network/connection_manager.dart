// lib/core/network/connection_manager.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'connection_state.dart';

/// مدير حالة الاتصال (الهاتف↔الخادم↔ESP32).
///
/// المسؤوليات:
/// - تخزين الحالات الثلاث + reconnecting + آخر قراءة.
/// - توفير setters للطبقات الأخرى (ApiClient/LiveClient/IngestionService).
/// - 10.2+ سيضيف نبضاً دورياً للخادم وعمليات إعادة الاتصال.
class ConnectionManager extends Notifier<ConnectionSnapshot> {
  @override
  ConnectionSnapshot build() => const ConnectionSnapshot.initial();

  void setServerReachable(bool value) {
    state = state.copyWith(serverReachable: value);
  }

  void setDeviceReachable(bool value) {
    state = state.copyWith(deviceReachable: value);
  }

  void setLocalDeviceReachable(bool value) {
    state = state.copyWith(localDeviceReachable: value);
  }

  void setReconnecting(bool value) {
    state = state.copyWith(reconnecting: value);
  }

  /// يُستدعى من طبقة الاستقبال عند وصول قراءة جديدة من ESP32.
  void markReadingAt(DateTime ts) {
    state = state.copyWith(lastReadingAt: ts);
  }
}

final connectionManagerProvider =
NotifierProvider<ConnectionManager, ConnectionSnapshot>(
  ConnectionManager.new,
);