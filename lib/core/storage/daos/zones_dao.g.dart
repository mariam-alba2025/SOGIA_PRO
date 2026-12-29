// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'zones_dao.dart';

// ignore_for_file: type=lint
mixin _$ZonesDaoMixin on DatabaseAccessor<AppDatabase> {
  $ZonesTable get zones => attachedDatabase.zones;
  ZonesDaoManager get managers => ZonesDaoManager(this);
}

class ZonesDaoManager {
  final _$ZonesDaoMixin _db;
  ZonesDaoManager(this._db);
  $$ZonesTableTableManager get zones =>
      $$ZonesTableTableManager(_db.attachedDatabase, _db.zones);
}
