// lib/core/shared_widgets/last_update_label.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/theme/colors.dart';
import '../network/connection_manager.dart';

/// يعرض «مباشر» إن كانت القراءة حديثة، أو «قبل X دقيقة» إن كانت أقدم.
class LastUpdateLabel extends ConsumerWidget {
  const LastUpdateLabel({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final snapshot = ref.watch(connectionManagerProvider);
    final ts = snapshot.lastReadingAt;

    if (ts == null) {
      if (compact) return const SizedBox.shrink();
      return Text(
        'لا قراءة بعد',
        style: TextStyle(fontSize: 10, color: AppColors.muted),
      );
    }

    final diff = DateTime.now().toUtc().difference(ts);
    final isFresh = diff < const Duration(seconds: 30);
    final text = isFresh
        ? 'مباشر'
        : diff.inMinutes < 1
        ? 'قبل ${diff.inSeconds} ثانية'
        : diff.inHours < 1
        ? 'قبل ${diff.inMinutes} دقيقة'
        : 'قبل ${diff.inHours} ساعة';

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isFresh) ...[
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: AppColors.success,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 4),
        ],
        Text(
          text,
          style: TextStyle(
            fontSize: 10,
            color: isFresh ? AppColors.success : AppColors.muted,
            fontWeight: isFresh ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}