// lib/core/storage/daos/commands_dao.dart
import 'package:drift/drift.dart';

import '../../domain/command_status.dart';
import '../database.dart';

part 'commands_dao.g.dart';

@DriftAccessor(tables: [Commands])
class CommandsDao extends DatabaseAccessor<AppDatabase>
    with _$CommandsDaoMixin {
  CommandsDao(super.db);

  Future<Command?> getById(String id) =>
      (select(commands)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<List<Command>> getRecent({int limit = 20}) =>
      (select(commands)
        ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])
        ..limit(limit))
          .get();

  Future<void> insert(CommandsCompanion cmd) => into(commands).insert(cmd);

  Future<void> updateStatus(
      String id,
      CommandStatus status, {
        String? reason,
        DateTime? ackedAt,
      }) async {
    await (update(commands)..where((t) => t.id.equals(id))).write(
      CommandsCompanion(
        status: Value(status),
        reason: reason != null ? Value(reason) : const Value.absent(),
        ackedAt: ackedAt != null ? Value(ackedAt) : const Value.absent(),
      ),
    );
  }
}