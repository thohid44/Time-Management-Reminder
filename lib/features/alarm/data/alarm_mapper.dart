import 'package:flutter/material.dart';
import 'package:note_alarm_app/core/database/collections/alarm_entity.dart';
import 'package:note_alarm_app/features/alarm/models/alarm_model.dart';

abstract final class AlarmMapper {
  static Alarm toDomain(AlarmEntity entity) {
    return Alarm(
      id: entity.alarmId,
      time: TimeOfDay(hour: entity.hour, minute: entity.minute),
      label: entity.label,
      repeatDays: List<int>.from(entity.repeatDays),
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      isEnabled: entity.isEnabled,
      tone: entity.tone,
      vibrationEnabled: entity.vibrationEnabled,
      snoozeMinutes: entity.snoozeMinutes,
      mathChallengeEnabled: entity.mathChallengeEnabled,
      customRepeat: entity.customRepeat,
      linkedNoteId: entity.linkedNoteId,
      snoozeUntil: entity.snoozeUntil,
    );
  }

  static AlarmEntity toEntity(Alarm alarm, {int? isarId}) {
    final entity = AlarmEntity()
      ..alarmId = alarm.id
      ..hour = alarm.time.hour
      ..minute = alarm.time.minute
      ..label = alarm.label
      ..repeatDays = List<int>.from(alarm.repeatDays)
      ..createdAt = alarm.createdAt
      ..updatedAt = alarm.updatedAt ?? alarm.createdAt
      ..isEnabled = alarm.isEnabled
      ..tone = alarm.tone
      ..vibrationEnabled = alarm.vibrationEnabled
      ..snoozeMinutes = alarm.snoozeMinutes
      ..mathChallengeEnabled = alarm.mathChallengeEnabled
      ..customRepeat = alarm.customRepeat
      ..linkedNoteId = alarm.linkedNoteId
      ..snoozeUntil = alarm.snoozeUntil;

    if (isarId != null) {
      entity.id = isarId;
    }
    return entity;
  }
}
