import 'package:isar_community/isar.dart';

part 'alarm_entity.g.dart';

@collection
class AlarmEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String alarmId;

  late int hour;

  late int minute;

  @Index(caseSensitive: false)
  late String label;

  /// DateTime weekday values (1=Mon … 7=Sun). Empty = once.
  late List<int> repeatDays;

  late DateTime createdAt;

  @Index()
  late DateTime updatedAt;

  @Index()
  late bool isEnabled;

  late String tone;

  late bool vibrationEnabled;

  late int snoozeMinutes;

  late bool mathChallengeEnabled;

  late bool customRepeat;

  String? linkedNoteId;

  /// Pending snooze fire time, if any.
  DateTime? snoozeUntil;
}
