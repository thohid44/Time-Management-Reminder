import 'package:flutter/material.dart';

class Alarm {
  const Alarm({
    required this.id,
    required this.time,
    required this.label,
    required this.repeatDays,
    required this.createdAt,
    this.updatedAt,
    this.isEnabled = true,
    this.tone = 'Default',
    this.vibrationEnabled = true,
    this.snoozeMinutes = 10,
    this.mathChallengeEnabled = false,
    this.customRepeat = false,
    this.linkedNoteId,
    this.snoozeUntil,
  });

  final String id;
  final TimeOfDay time;
  final String label;
  final List<int> repeatDays;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final bool isEnabled;
  final String tone;
  final bool vibrationEnabled;
  final int snoozeMinutes;
  final bool mathChallengeEnabled;
  final bool customRepeat;
  final String? linkedNoteId;
  final DateTime? snoozeUntil;

  bool get repeatsDaily => repeatDays.length == 7;

  String get repeatLabel {
    if (repeatDays.isEmpty) return 'Once';
    if (repeatsDaily) return 'Every day';
    if (repeatDays.length == 5 &&
        repeatDays.contains(DateTime.monday) &&
        repeatDays.contains(DateTime.friday) &&
        !repeatDays.contains(DateTime.saturday) &&
        !repeatDays.contains(DateTime.sunday)) {
      return 'Weekdays';
    }
    return repeatDays.map(AlarmWeekday.shortLabel).join(', ');
  }

  bool get isNextToday {
    if (!isEnabled) return false;
    final now = DateTime.now();
    final next = nextFireDateTime();
    if (next == null) return false;
    return next.year == now.year &&
        next.month == now.month &&
        next.day == now.day;
  }

  /// Next wall-clock fire time, or null if disabled.
  DateTime? nextFireDateTime({DateTime? from}) {
    if (!isEnabled) return null;

    final now = from ?? DateTime.now();
    if (snoozeUntil != null && snoozeUntil!.isAfter(now)) {
      return snoozeUntil;
    }

    final todayAtAlarm = DateTime(
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
    );

    if (repeatDays.isEmpty) {
      if (todayAtAlarm.isAfter(now)) return todayAtAlarm;
      return todayAtAlarm.add(const Duration(days: 1));
    }

    for (var offset = 0; offset <= 7; offset++) {
      final candidateDay =
          DateTime(now.year, now.month, now.day).add(Duration(days: offset));
      final candidate = DateTime(
        candidateDay.year,
        candidateDay.month,
        candidateDay.day,
        time.hour,
        time.minute,
      );
      if (!repeatDays.contains(candidate.weekday)) continue;
      if (candidate.isAfter(now)) return candidate;
    }
    return null;
  }

  Alarm copyWith({
    String? id,
    TimeOfDay? time,
    String? label,
    List<int>? repeatDays,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isEnabled,
    String? tone,
    bool? vibrationEnabled,
    int? snoozeMinutes,
    bool? mathChallengeEnabled,
    bool? customRepeat,
    String? linkedNoteId,
    DateTime? snoozeUntil,
    bool clearLinkedNoteId = false,
    bool clearSnoozeUntil = false,
  }) {
    return Alarm(
      id: id ?? this.id,
      time: time ?? this.time,
      label: label ?? this.label,
      repeatDays: repeatDays ?? this.repeatDays,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isEnabled: isEnabled ?? this.isEnabled,
      tone: tone ?? this.tone,
      vibrationEnabled: vibrationEnabled ?? this.vibrationEnabled,
      snoozeMinutes: snoozeMinutes ?? this.snoozeMinutes,
      mathChallengeEnabled:
          mathChallengeEnabled ?? this.mathChallengeEnabled,
      customRepeat: customRepeat ?? this.customRepeat,
      linkedNoteId:
          clearLinkedNoteId ? null : (linkedNoteId ?? this.linkedNoteId),
      snoozeUntil:
          clearSnoozeUntil ? null : (snoozeUntil ?? this.snoozeUntil),
    );
  }
}

abstract final class AlarmWeekday {
  static const List<int> all = [
    DateTime.monday,
    DateTime.tuesday,
    DateTime.wednesday,
    DateTime.thursday,
    DateTime.friday,
    DateTime.saturday,
    DateTime.sunday,
  ];

  static String shortLabel(int weekday) => switch (weekday) {
        DateTime.monday => 'M',
        DateTime.tuesday => 'T',
        DateTime.wednesday => 'W',
        DateTime.thursday => 'T',
        DateTime.friday => 'F',
        DateTime.saturday => 'S',
        DateTime.sunday => 'S',
        _ => '?',
      };

  static String fullLabel(int weekday) => switch (weekday) {
        DateTime.monday => 'Mon',
        DateTime.tuesday => 'Tue',
        DateTime.wednesday => 'Wed',
        DateTime.thursday => 'Thu',
        DateTime.friday => 'Fri',
        DateTime.saturday => 'Sat',
        DateTime.sunday => 'Sun',
        _ => '?',
      };

  static const List<String> toneOptions = [
    'Default',
    'Classic',
    'Digital',
    'Gentle',
    'Rooster',
  ];

  static const List<int> snoozeOptions = [5, 10, 15];
}
