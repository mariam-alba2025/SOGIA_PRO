// test/unit/live_message_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:pro_sogia/core/network/live/live_message.dart';

void main() {
  group('LiveEventType', () {
    test('fromWire matches all known types', () {
      expect(LiveEventType.fromWire('telemetry'), LiveEventType.telemetry);
      expect(LiveEventType.fromWire('device_status'), LiveEventType.deviceStatus);
      expect(LiveEventType.fromWire('alert_updated'), LiveEventType.alertUpdated);
      expect(LiveEventType.fromWire('command_status'), LiveEventType.commandStatus);
    });

    test('fromWire returns null for unknown', () {
      expect(LiveEventType.fromWire('unknown'), isNull);
    });
  });

  group('LiveMessage.fromJson', () {
    test('parses valid telemetry message', () {
      final msg = LiveMessage.fromJson({
        'type': 'telemetry',
        'message_id': 'm1',
        'timestamp': '2026-12-25T10:15:30Z',
        'payload': {'zone_id': 'zone_1', 'value': 50},
        'schema_version': '1.0.0',
      });
      expect(msg.type, LiveEventType.telemetry);
      expect(msg.messageId, 'm1');
      expect(msg.timestamp, DateTime.utc(2026, 12, 25, 10, 15, 30));
      expect(msg.payload['zone_id'], 'zone_1');
      expect(msg.schemaVersion, '1.0.0');
    });

    test('throws on unknown type', () {
      expect(
            () => LiveMessage.fromJson({
          'type': 'unknown_event',
          'message_id': 'm1',
          'timestamp': '2026-12-25T10:15:30Z',
          'payload': {},
        }),
        throwsFormatException,
      );
    });

    test('throws on missing timestamp', () {
      expect(
            () => LiveMessage.fromJson({
          'type': 'telemetry',
          'message_id': 'm1',
          'payload': {},
        }),
        throwsFormatException,
      );
    });

    test('default schema_version when omitted', () {
      final msg = LiveMessage.fromJson({
        'type': 'telemetry',
        'message_id': 'm1',
        'timestamp': '2026-12-25T10:15:30Z',
        'payload': {},
      });
      expect(msg.schemaVersion, '1.0.0');
    });

    test('default message_id when omitted', () {
      final msg = LiveMessage.fromJson({
        'type': 'telemetry',
        'timestamp': '2026-12-25T10:15:30Z',
        'payload': {},
      });
      expect(msg.messageId, '');
    });
  });

  group('LiveMessage.toJson', () {
    test('round-trips through JSON', () {
      final original = LiveMessage(
        type: LiveEventType.deviceStatus,
        messageId: 'm2',
        timestamp: DateTime.utc(2026, 12, 25, 10, 15, 30),
        payload: {'pump': 'running'},
      );
      final json = original.toJson();
      final parsed = LiveMessage.fromJson(json);
      expect(parsed.type, original.type);
      expect(parsed.messageId, original.messageId);
      expect(parsed.timestamp, original.timestamp);
      expect(parsed.payload, original.payload);
      expect(parsed.schemaVersion, original.schemaVersion);
    });
  });
}