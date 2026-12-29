// lib/core/storage/database_provider.dart
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'database.dart';
import 'demo_seed.dart';

/// قاعدة البيانات. تُنشأ (in-memory) وتُبذَر عند أول قراءة.
///
/// عند التحول إلى file-based لاحقاً تُستبدل بـ NativeDatabase.create.
final appDatabaseProvider = FutureProvider<AppDatabase>((ref) async {
  final db = AppDatabase(NativeDatabase.memory());
  ref.onDispose(db.close);
  await seedDemoDataIfEmpty(db);
  return db;
});