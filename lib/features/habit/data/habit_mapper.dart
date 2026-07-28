import 'package:flutter/material.dart';
import 'package:note_alarm_app/core/database/collections/habit_entity.dart';
import 'package:note_alarm_app/features/habit/models/habit_model.dart';

abstract final class HabitMapper {
  static Habit toDomain(HabitEntity entity) {
    return Habit(
      id: entity.habitId,
      name: entity.name,
      icon: IconData(entity.iconCodePoint, fontFamily: 'MaterialIcons'),
      color: Color(entity.colorValue),
      todayCount: entity.todayCount,
      weeklyStreak: entity.weeklyStreak,
      monthlyProgress: entity.monthlyProgress,
      targetPerDay: entity.targetPerDay,
      weeklyCompletion: List<double>.from(entity.weeklyCompletion),
      bestStreak: entity.bestStreak,
      frequency: HabitFrequency.values.firstWhere(
        (e) => e.name == entity.frequency,
        orElse: () => HabitFrequency.daily,
      ),
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      lastTrackedDate: entity.lastTrackedDate,
    );
  }

  static HabitEntity toEntity(Habit habit, {int? isarId}) {
    final now = DateTime.now();
    final entity = HabitEntity()
      ..habitId = habit.id
      ..name = habit.name
      ..iconCodePoint = habit.icon.codePoint
      ..colorValue = habit.color.toARGB32()
      ..todayCount = habit.todayCount
      ..weeklyStreak = habit.weeklyStreak
      ..bestStreak = habit.bestStreak
      ..monthlyProgress = habit.monthlyProgress
      ..targetPerDay = habit.targetPerDay
      ..weeklyCompletion = List<double>.from(habit.weeklyCompletion)
      ..frequency = habit.frequency.name
      ..createdAt = habit.createdAt ?? now
      ..updatedAt = habit.updatedAt ?? now
      ..lastTrackedDate = habit.lastTrackedDate;

    if (isarId != null) entity.id = isarId;
    return entity;
  }
}
