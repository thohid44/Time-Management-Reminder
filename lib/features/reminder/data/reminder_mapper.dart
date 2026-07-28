import 'package:flutter/material.dart';
import 'package:note_alarm_app/core/database/collections/reminder_entity.dart';
import 'package:note_alarm_app/features/reminder/models/reminder_model.dart';

abstract final class ReminderMapper {
  static Reminder toDomain(ReminderEntity entity) {
    return Reminder(
      id: entity.reminderId,
      title: entity.title,
      description: entity.description,
      dateTime: entity.dateTime,
      repeat: _repeatFromStorage(entity.repeat),
      priority: _priorityFromStorage(entity.priority),
      category: entity.category,
      color: Color(entity.colorValue),
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      location: entity.location,
      notificationEnabled: entity.notificationEnabled,
      isCompleted: entity.isCompleted,
      isArchived: entity.isArchived,
      hasImage: entity.hasImage || (entity.imagePath?.isNotEmpty ?? false),
      hasVoice: entity.hasVoice || (entity.voicePath?.isNotEmpty ?? false),
      hasPdf: entity.hasPdf || (entity.pdfPath?.isNotEmpty ?? false),
      imagePath: entity.imagePath,
      voicePath: entity.voicePath,
      pdfPath: entity.pdfPath,
    );
  }

  static ReminderEntity toEntity(Reminder reminder, {int? isarId}) {
    final entity = ReminderEntity()
      ..reminderId = reminder.id
      ..title = reminder.title
      ..description = reminder.description
      ..dateTime = reminder.dateTime
      ..repeat = reminder.repeat.name
      ..priority = reminder.priority.name
      ..category = reminder.category
      ..colorValue = reminder.color.toARGB32()
      ..createdAt = reminder.createdAt
      ..updatedAt = reminder.updatedAt ?? reminder.createdAt
      ..location = reminder.location
      ..notificationEnabled = reminder.notificationEnabled
      ..isCompleted = reminder.isCompleted
      ..isArchived = reminder.isArchived
      ..hasImage = reminder.hasImage
      ..hasVoice = reminder.hasVoice
      ..hasPdf = reminder.hasPdf
      ..imagePath = reminder.imagePath
      ..voicePath = reminder.voicePath
      ..pdfPath = reminder.pdfPath;

    if (isarId != null) {
      entity.id = isarId;
    }
    return entity;
  }

  static ReminderRepeat _repeatFromStorage(String value) {
    return ReminderRepeat.values.firstWhere(
      (e) => e.name == value,
      orElse: () => ReminderRepeat.none,
    );
  }

  static ReminderPriority _priorityFromStorage(String value) {
    return ReminderPriority.values.firstWhere(
      (e) => e.name == value,
      orElse: () => ReminderPriority.medium,
    );
  }
}
