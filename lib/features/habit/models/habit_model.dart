import 'package:flutter/material.dart';

enum HabitFrequency { daily, weekly, monthly }

class Habit {
  const Habit({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.todayCount,
    required this.weeklyStreak,
    required this.monthlyProgress,
    required this.targetPerDay,
    required this.weeklyCompletion,
    this.bestStreak = 0,
    this.frequency = HabitFrequency.daily,
    this.createdAt,
    this.updatedAt,
    this.lastTrackedDate,
  });

  final String id;
  final String name;
  final IconData icon;
  final Color color;
  final int todayCount;
  final int weeklyStreak;
  final double monthlyProgress;
  final int targetPerDay;
  final List<double> weeklyCompletion;
  final int bestStreak;
  final HabitFrequency frequency;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? lastTrackedDate;

  double get todayProgress {
    if (targetPerDay <= 0) return 0;
    return (todayCount / targetPerDay).clamp(0.0, 1.0);
  }

  bool get isCompletedToday => todayProgress >= 1;

  int get currentStreak => weeklyStreak;

  String get todayLabel {
    if (targetPerDay <= 1) {
      return isCompletedToday ? 'Done' : 'Pending';
    }
    return '$todayCount/$targetPerDay';
  }

  Habit copyWith({
    String? id,
    String? name,
    IconData? icon,
    Color? color,
    int? todayCount,
    int? weeklyStreak,
    double? monthlyProgress,
    int? targetPerDay,
    List<double>? weeklyCompletion,
    int? bestStreak,
    HabitFrequency? frequency,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? lastTrackedDate,
  }) {
    return Habit(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      todayCount: todayCount ?? this.todayCount,
      weeklyStreak: weeklyStreak ?? this.weeklyStreak,
      monthlyProgress: monthlyProgress ?? this.monthlyProgress,
      targetPerDay: targetPerDay ?? this.targetPerDay,
      weeklyCompletion: weeklyCompletion ?? this.weeklyCompletion,
      bestStreak: bestStreak ?? this.bestStreak,
      frequency: frequency ?? this.frequency,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      lastTrackedDate: lastTrackedDate ?? this.lastTrackedDate,
    );
  }
}

abstract final class HabitConstants {
  static const weekDayLabels = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
}
