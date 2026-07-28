import 'package:isar_community/isar.dart';

part 'calendar_event_entity.g.dart';

@collection
class CalendarEventEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String eventId;

  @Index(caseSensitive: false)
  late String title;

  @Index()
  late DateTime date;

  late int hour;

  late int minute;

  late int colorValue;

  /// CalendarEventType name
  @Index()
  late String type;

  String? description;

  String? location;

  late DateTime createdAt;

  @Index()
  late DateTime updatedAt;
}
