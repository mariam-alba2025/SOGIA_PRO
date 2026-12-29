// lib/core/shared_widgets/connection_badge.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/theme/colors.dart';
import '../network/connection_manager.dart';
import '../network/connection_state.dart';

/// شارة صغيرة لحالة الاتصال.
class ConnectionBadge extends ConsumerWidget {
  const ConnectionBadge({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final snapshot = ref.watch(connectionManagerProvider);
    final status = snapshot.status;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _bg(status),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (status == ConnectionStatus.reconnecting)
            SizedBox(
              width: 10,
              height: 10,
              child: CircularProgressIndicator(
                strokeWidth: 1.5,
                color: _fg(status),
              ),
            )
          else
            Icon(_icon(status), size: 13, color: _fg(status)),
          const SizedBox(width: 4),
          Text(
            _label(status),
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: _fg(status),
            ),
          ),
        ],
      ),
    );
  }

  String _label(ConnectionStatus s) => switch (s) {
    ConnectionStatus.connected => 'متصل',
    ConnectionStatus.deviceOffline => 'الجهاز غير متصل',
    ConnectionStatus.localOnly => 'محلي فقط',
    ConnectionStatus.disconnected => 'غير متصل',
    ConnectionStatus.reconnecting => 'جارٍ إعادة الاتصال',
  };

  IconData _icon(ConnectionStatus s) => switch (s) {
    ConnectionStatus.connected => Icons.cloud_done_outlined,
    ConnectionStatus.deviceOffline => Icons.cloud_off_outlined,
    ConnectionStatus.localOnly => Icons.wifi_tethering,
    ConnectionStatus.disconnected => Icons.cloud_off,
    ConnectionStatus.reconnecting => Icons.sync,
  };

  Color _fg(ConnectionStatus s) => switch (s) {
    ConnectionStatus.connected => AppColors.success,
    ConnectionStatus.deviceOffline => AppColors.warning,
    ConnectionStatus.localOnly => AppColors.water,
    ConnectionStatus.disconnected => AppColors.critical,
    ConnectionStatus.reconnecting => AppColors.muted,
  };

  Color _bg(ConnectionStatus s) => _fg(s).withValues(alpha: 0.12);
}