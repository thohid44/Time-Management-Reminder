import 'package:flutter/material.dart';
import 'package:note_alarm_app/core/database/collections/calendar_event_entity.dart';
import 'package:note_alarm_app/features/calendar/models/calendar_event_model.dart';

abstract final class CalendarEventMapper {
  static CalendarEvent toDomain(CalendarEventEntity entity) {
    return CalendarEvent(
      id: entity.eventId,
      title: entity.title,
      date: DateTime(entity.date.year, entity.date.month, entity.date.day),
      time: TimeOfDay(hour: entity.hour, minute: entity.minute),
      color: Color(entity.colorValue),
      type: CalendarEventType.values.firstWhere(
        (e) => e.name == entity.type,
        orElse: () => CalendarEventType.event,
      ),
      description: entity.description,
      location: entity.location,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  static CalendarEventEntity toEntity(CalendarEvent event, {int? isarId}) {
    final now = DateTime.now();
    final entity = CalendarEventEntity()
      ..eventId = event.id
      ..title = event.title
      ..date = DateTime(event.date.year, event.date.month, event.date.day)
      ..hour = event.time.hour
      ..minute = event.time.minute
      ..colorValue = event.color.toARGB32()
      ..type = event.type.name
      ..description = event.description
      ..location = event.location
      ..createdAt = event.createdAt ?? now
      ..updatedAt = event.updatedAt ?? now;

    if (isarId != null) {
      entity.id = isarId;
    }
    return entity;
  }
}
