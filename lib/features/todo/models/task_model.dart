import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/utils/date_utils.dart';

enum TaskPriority { low, medium, high }

enum TaskListTab { all, active, completed }

enum TaskRepeat { none, daily, weekly, monthly }

class Task {
  const Task({
    required this.id,
    required this.title,
    required this.priority,
    required this.category,
    required this.createdAt,
    this.updatedAt,
    this.dueDate,
    this.isCompleted = false,
    this.progress = 0,
    this.repeat = TaskRepeat.none,
    this.isArchived = false,
  });

  final String id;
  final String title;
  final TaskPriority priority;
  final String category;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final DateTime? dueDate;
  final bool isCompleted;
  final double progress;
  final TaskRepeat repeat;
  final bool isArchived;

  String get priorityLabel {
    switch (priority) {
      case TaskPriority.low:
        return 'Low';
      case TaskPriority.medium:
        return 'Medium';
      case TaskPriority.high:
        return 'High';
    }
  }

  Color get priorityColor {
    switch (priority) {
      case TaskPriority.low:
        return AppColors.secondary;
      case TaskPriority.medium:
        return AppColors.accent;
      case TaskPriority.high:
        return AppColors.error;
    }
  }

  DateTime? get dueDateOnly {
    if (dueDate == null) return null;
    return DateTime(dueDate!.year, dueDate!.month, dueDate!.day);
  }

  bool get isDueToday {
    if (dueDate == null) return false;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return dueDateOnly == today;
  }

  bool get isOverdue {
    if (isCompleted || dueDate == null) return false;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return dueDateOnly!.isBefore(today);
  }

  bool get isDueTodayOrOverdue => isDueToday || isOverdue;

  String get dueTimeLabel {
    if (dueDate == null) return 'No due date';
    if (isDueToday) {
      return DateUtilsHelper.formatTime(TimeOfDay.fromDateTime(dueDate!));
    }
    if (isOverdue) return 'Overdue';
    return DateFormat('MMM d').format(dueDate!);
  }

  Task copyWith({
    String? id,
    String? title,
    TaskPriority? priority,
    String? category,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? dueDate,
    bool? isCompleted,
    double? progress,
    TaskRepeat? repeat,
    bool? isArchived,
    bool clearDueDate = false,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      priority: priority ?? this.priority,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      dueDate: clearDueDate ? null : (dueDate ?? this.dueDate),
      isCompleted: isCompleted ?? this.isCompleted,
      progress: progress ?? this.progress,
      repeat: repeat ?? this.repeat,
      isArchived: isArchived ?? this.isArchived,
    );
  }
}

abstract final class TaskConstants {
  static const categories = [
    'Work',
    'Personal',
    'Health',
    'Shopping',
    'Learning',
    'Other',
  ];

  static String priorityLabel(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.low:
        return 'Low';
      case TaskPriority.medium:
        return 'Medium';
      case TaskPriority.high:
        return 'High';
    }
  }

  static String repeatLabel(TaskRepeat repeat) => switch (repeat) {
        TaskRepeat.none => 'Never',
        TaskRepeat.daily => 'Daily',
        TaskRepeat.weekly => 'Weekly',
        TaskRepeat.monthly => 'Monthly',
      };
}
