// lib/features/zones/domain/command.dart
import 'dart:math';

import '../../../core/domain/command_status.dart';

/// أنواع أوامر التحكم المدعومة.
enum CommandType {
  startIrrigation('start_irrigation'),
  stopIrrigation('stop_irrigation'),
  resumeAuto('resume_auto'),
  setMoistureThresholds('set_moisture_thresholds'),
  emergencyStop('emergency_stop'),
  emergencyResume('emergency_resume');

  final String wireName;
  const CommandType(this.wireName);

  static CommandType? fromWire(String s) {
    for (final t in values) {
      if (t.wireName == s) return t;
    }
    return null;
  }
}

/// أمر تحكم واحد يُرسل إلى ESP32.
class Command {
  final String id;
  final CommandType type;
  final String? zoneId;
  final String payloadJson;
  final CommandStatus status;
  final DateTime createdAt;
  final DateTime expiresAt;
  final DateTime? ackedAt;
  final String? reason;

  const Command({
    required this.id,
    required this.type,
    this.zoneId,
    required this.payloadJson,
    required this.status,
    required this.createdAt,
    required this.expiresAt,
    this.ackedAt,
    this.reason,
  });

  factory Command.startIrrigation(String zoneId) {
    final now = DateTime.now().toUtc();
    return Command(
      id: _generateCommandId(),
      type: CommandType.startIrrigation,
      zoneId: zoneId,
      payloadJson: '{}',
      status: CommandStatus.sent,
      createdAt: now,
      expiresAt: now.add(const Duration(seconds: 30)),
    );
  }

  factory Command.stopIrrigation(String zoneId) {
    final now = DateTime.now().toUtc();
    return Command(
      id: _generateCommandId(),
      type: CommandType.stopIrrigation,
      zoneId: zoneId,
      payloadJson: '{}',
      status: CommandStatus.sent,
      createdAt: now,
      expiresAt: now.add(const Duration(seconds: 30)),
    );
  }

  factory Command.resumeAuto(String zoneId) {
    final now = DateTime.now().toUtc();
    return Command(
      id: _generateCommandId(),
      type: CommandType.resumeAuto,
      zoneId: zoneId,
      payloadJson: '{}',
      status: CommandStatus.sent,
      createdAt: now,
      expiresAt: now.add(const Duration(seconds: 30)),
    );
  }

  factory Command.setMoistureThresholds({
    required String zoneId,
    required int start,
    required int stop,
  }) {
    final now = DateTime.now().toUtc();
    return Command(
      id: _generateCommandId(),
      type: CommandType.setMoistureThresholds,
      zoneId: zoneId,
      payloadJson: '{"start":$start,"stop":$stop}',
      status: CommandStatus.sent,
      createdAt: now,
      expiresAt: now.add(const Duration(seconds: 30)),
    );
  }

  /// أمر إيقاف طوارئ شامل — بلا منطقة.
  factory Command.emergencyStop() {
    final now = DateTime.now().toUtc();
    return Command(
      id: _generateCommandId(),
      type: CommandType.emergencyStop,
      zoneId: null,
      payloadJson: '{}',
      status: CommandStatus.sent,
      createdAt: now,
      expiresAt: now.add(const Duration(seconds: 30)),
    );
  }

  /// أمر استئناف شامل — بلا منطقة.
  factory Command.emergencyResume() {
    final now = DateTime.now().toUtc();
    return Command(
      id: _generateCommandId(),
      type: CommandType.emergencyResume,
      zoneId: null,
      payloadJson: '{}',
      status: CommandStatus.sent,
      createdAt: now,
      expiresAt: now.add(const Duration(seconds: 30)),
    );
  }
}

String _generateCommandId() {
  final ts = DateTime.now().toUtc().microsecondsSinceEpoch;
  final r = Random().nextInt(0x7FFFFFFF);
  return 'cmd_${ts}_${r.toRadixString(16)}';
}