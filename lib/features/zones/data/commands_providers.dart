// lib/features/zones/data/commands_providers.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_providers.dart';
import '../../../core/storage/database_provider.dart';
import 'command_service.dart';

/// خدمة أوامر التحكم (شبكة-أولاً عبر MockApiInterceptor في DemoMode).
final commandServiceProvider = Provider<CommandService>((ref) {
  final dbAsync = ref.watch(appDatabaseProvider);
  final api = ref.watch(apiClientProvider);
  return dbAsync.when(
    data: (database) => CommandService(database, api: api),
    loading: () => throw StateError('قاعدة البيانات لم تُهيَّأ بعد'),
    error: (e, _) => throw StateError('فشل تحميل قاعدة البيانات: $e'),
  );
});