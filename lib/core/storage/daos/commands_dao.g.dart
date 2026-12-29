// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'commands_dao.dart';

// ignore_for_file: type=lint
mixin _$CommandsDaoMixin on DatabaseAccessor<AppDatabase> {
  $CommandsTable get commands => attachedDatabase.commands;
  CommandsDaoManager get managers => CommandsDaoManager(this);
}

class CommandsDaoManager {
  final _$CommandsDaoMixin _db;
  CommandsDaoManager(this._db);
  $$CommandsTableTableManager get commands =>
      $$CommandsTableTableManager(_db.attachedDatabase, _db.commands);
}
