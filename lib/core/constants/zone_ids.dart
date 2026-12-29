// lib/core/constants/zone_ids.dart

/// المعرّفات التقنية الثابتة للمناطق الأربع (وفق القسم 3.1 من الوثيقة).
///
/// تغيير الاسم الظاهر للمنطقة لا يغيّر هذه المعرّفات.
class ZoneIds {
  ZoneIds._();

  static const String zone1 = 'zone_1';
  static const String zone2 = 'zone_2';
  static const String zone3 = 'zone_3';
  static const String zone4 = 'zone_4';

  static const List<String> all = [zone1, zone2, zone3, zone4];
}