// lib/features/emergency/data/emergency_providers.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/storage/database_provider.dart';

/// حالة الطوارئ العامة للمزرعة. تُقرأ من AppMeta (المصدر الوحيد:
/// ESP32 محلياً — في Demo نستخدم meta.emergency).
final emergencyActiveProvider = FutureProvider<bool>((ref) async {
  final db = await ref.watch(appDatabaseProvider.future);
  final row = await (db.select(db.appMeta)
    ..where((t) => t.key.equals('emergency')))
      .getSingleOrNull();
  return row?.value == 'active';
});