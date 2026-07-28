import 'package:note_alarm_app/features/alarm/models/alarm_model.dart';

/// Helpers around next-fire and snooze timing for alarms.
abstract final class AlarmScheduler {
  static DateTime? nextFireDateTime(Alarm alarm, {DateTime? from}) {
    return alarm.nextFireDateTime(from: from);
  }

  static DateTime snoozeUntil(Alarm alarm, {DateTime? from}) {
    final base = from ?? DateTime.now();
    return base.add(Duration(minutes: alarm.snoozeMinutes));
  }

  static bool firesToday(Alarm alarm, {DateTime? from}) {
    return alarm.isNextToday;
  }
}
