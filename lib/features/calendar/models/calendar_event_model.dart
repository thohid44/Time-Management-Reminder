import 'package:flutter/material.dart';

enum CalendarEventType { reminder, task, event }

class CalendarEvent {
  const CalendarEvent({
    required this.id,
    required this.title,
    required this.date,
    required this.time,
    required this.color,
    required this.type,
    this.description,
    this.location,
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String title;
  final DateTime date;
  final TimeOfDay time;
  final Color color;
  final CalendarEventType type;
  final String? description;
  final String? location;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  DateTime get dateTime => DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );

  DateTime get dateOnly => DateTime(date.year, date.month, date.day);

  String get typeLabel {
    switch (type) {
      case CalendarEventType.reminder:
        return 'Reminder';
      case CalendarEventType.task:
        return 'Task';
      case CalendarEventType.event:
        return 'Event';
    }
  }

  IconData get typeIcon {
    switch (type) {
      case CalendarEventType.reminder:
        return Icons.notifications_active_rounded;
      case CalendarEventType.task:
        return Icons.check_circle_outline_rounded;
      case CalendarEventType.event:
        return Icons.event_rounded;
    }
  }

  CalendarEvent copyWith({
    String? id,
    String? title,
    DateTime? date,
    TimeOfDay? time,
    Color? color,
    CalendarEventType? type,
    String? description,
    String? location,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool clearDescription = false,
    bool clearLocation = false,
  }) {
    return CalendarEvent(
      id: id ?? this.id,
      title: title ?? this.title,
      date: date ?? this.date,
      time: time ?? this.time,
      color: color ?? this.color,
      type: type ?? this.type,
      description: clearDescription ? null : (description ?? this.description),
      location: clearLocation ? null : (location ?? this.location),
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

abstract final class CalendarEventConstants {
  static Color colorForType(CalendarEventType type) {
    switch (type) {
      case CalendarEventType.reminder:
        return const Color(0xFF14B8A6);
      case CalendarEventType.task:
        return const Color(0xFF4F46E5);
      case CalendarEventType.event:
        return const Color(0xFFF59E0B);
    }
  }
}
