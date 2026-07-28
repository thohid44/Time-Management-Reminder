import 'package:flutter/material.dart';

class DashboardReminder {
  const DashboardReminder({
    required this.id,
    required this.title,
    required this.time,
    required this.priority,
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final TimeOfDay time;
  final String priority;
  final bool isCompleted;
}

class DashboardAlarm {
  const DashboardAlarm({
    required this.id,
    required this.label,
    required this.time,
    required this.repeatLabel,
    this.isEnabled = true,
  });

  final String id;
  final String label;
  final TimeOfDay time;
  final String repeatLabel;
  final bool isEnabled;
}

class DashboardTask {
  const DashboardTask({
    required this.id,
    required this.title,
    required this.priority,
    required this.dueTime,
    this.isCompleted = false,
    this.progress = 0,
  });

  final String id;
  final String title;
  final String priority;
  final String dueTime;
  final bool isCompleted;
  final double progress;
}

class DashboardNotePreview {
  const DashboardNotePreview({
    required this.id,
    required this.title,
    required this.preview,
    required this.color,
    required this.updatedAt,
    this.isPinned = false,
  });

  final String id;
  final String title;
  final String preview;
  final Color color;
  final DateTime updatedAt;
  final bool isPinned;
}

class WeeklyProgress {
  const WeeklyProgress({
    required this.completedTasks,
    required this.totalTasks,
    required this.completedReminders,
    required this.totalReminders,
  });

  final int completedTasks;
  final int totalTasks;
  final int completedReminders;
  final int totalReminders;

  double get overallPercent {
    final total = totalTasks + totalReminders;
    if (total == 0) return 0;
    return (completedTasks + completedReminders) / total;
  }
}

class HabitProgress {
  const HabitProgress({
    required this.completedToday,
    required this.totalHabits,
    required this.bestStreak,
  });

  final int completedToday;
  final int totalHabits;
  final int bestStreak;

  double get percent =>
      totalHabits == 0 ? 0 : completedToday / totalHabits;
}

class ExpenseSummary {
  const ExpenseSummary({
    required this.income,
    required this.expense,
    required this.currency,
  });

  final double income;
  final double expense;
  final String currency;

  double get balance => income - expense;
}
