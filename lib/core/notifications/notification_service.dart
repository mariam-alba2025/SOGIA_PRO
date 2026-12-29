// lib/core/notifications/notification_service.dart
import 'dart:async';

import 'package:flutter/material.dart';

import '../../app/theme/colors.dart';
import 'notification_event.dart';

abstract class NotificationService {
  Stream<NotificationEvent> get events;
  void show(NotificationEvent event);
  void dispose();
}

/// تنفيذ تجريبي: يفحص التفضيلات + يبثّ + يعرض SnackBar عبر ScaffoldMessenger.
class DevNotificationService implements NotificationService {
  final GlobalKey<ScaffoldMessengerState> _messengerKey;
  final bool Function(NotificationSeverity) _isAllowed;
  final StreamController<NotificationEvent> _ctrl =
  StreamController<NotificationEvent>.broadcast();

  DevNotificationService(this._messengerKey, this._isAllowed);

  @override
  Stream<NotificationEvent> get events => _ctrl.stream;

  @override
  void show(NotificationEvent event) {
    if (_ctrl.isClosed) return;
    if (!_isAllowed(event.severity)) return;

    _ctrl.add(event);

    final messenger = _messengerKey.currentState;
    if (messenger != null) {
      messenger.hideCurrentSnackBar();
      messenger.showSnackBar(SnackBar(
        backgroundColor: _bg(event.severity),
        duration: const Duration(seconds: 4),
        content: Row(
          children: [
            Icon(_icon(event.severity), color: Colors.white, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    event.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      color: Colors.white,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    event.body,
                    style:
                    const TextStyle(fontSize: 11, color: Colors.white70),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ));
    }
  }

  Color _bg(NotificationSeverity s) => switch (s) {
    NotificationSeverity.critical => AppColors.critical,
    NotificationSeverity.warning => AppColors.warning,
    NotificationSeverity.info => AppColors.water,
  };

  IconData _icon(NotificationSeverity s) => switch (s) {
    NotificationSeverity.critical => Icons.error_outline,
    NotificationSeverity.warning => Icons.warning_amber_rounded,
    NotificationSeverity.info => Icons.info_outline,
  };

  @override
  void dispose() {
    if (!_ctrl.isClosed) _ctrl.close();
  }
}