import 'package:flutter/material.dart';

enum ReminderPriority { low, medium, high }

enum ReminderRepeat { none, daily, weekly, monthly, custom }

enum ReminderListTab { today, upcoming, completed }

enum ReminderSort {
  dateAsc,
  dateDesc,
  titleAsc,
  titleDesc,
  priorityDesc,
  recentlyAdded,
  recentlyUpdated,
}

class ReminderFilter {
  const ReminderFilter({
    this.category,
    this.priority,
    this.status,
  });

  final String? category;
  final ReminderPriority? priority;

  /// pending | completed | archived
  final String? status;

  static const empty = ReminderFilter();

  bool get hasActiveFilters =>
      category != null || priority != null || status != null;

  ReminderFilter copyWith({
    String? category,
    ReminderPriority? priority,
    String? status,
    bool clearCategory = false,
    bool clearPriority = false,
    bool clearStatus = false,
  }) {
    return ReminderFilter(
      category: clearCategory ? null : (category ?? this.category),
      priority: clearPriority ? null : (priority ?? this.priority),
      status: clearStatus ? null : (status ?? this.status),
    );
  }
}

class Reminder {
  const Reminder({
    required this.id,
    required this.title,
    required this.description,
    required this.dateTime,
    required this.repeat,
    required this.priority,
    required this.category,
    required this.color,
    required this.createdAt,
    this.updatedAt,
    this.location,
    this.notificationEnabled = true,
    this.isCompleted = false,
    this.isArchived = false,
    this.hasImage = false,
    this.hasVoice = false,
    this.hasPdf = false,
    this.imagePath,
    this.voicePath,
    this.pdfPath,
  });

  final String id;
  final String title;
  final String description;
  final DateTime dateTime;
  final ReminderRepeat repeat;
  final ReminderPriority priority;
  final String category;
  final Color color;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final String? location;
  final bool notificationEnabled;
  final bool isCompleted;
  final bool isArchived;
  final bool hasImage;
  final bool hasVoice;
  final bool hasPdf;
  final String? imagePath;
  final String? voicePath;
  final String? pdfPath;

  DateTime get dateOnly =>
      DateTime(dateTime.year, dateTime.month, dateTime.day);

  TimeOfDay get time => TimeOfDay.fromDateTime(dateTime);

  bool get isToday {
    final now = DateTime.now();
    return dateTime.year == now.year &&
        dateTime.month == now.month &&
        dateTime.day == now.day;
  }

  bool get isUpcoming {
    if (isCompleted || isArchived) return false;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return dateOnly.isAfter(today);
  }

  Reminder copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? dateTime,
    ReminderRepeat? repeat,
    ReminderPriority? priority,
    String? category,
    Color? color,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? location,
    bool? notificationEnabled,
    bool? isCompleted,
    bool? isArchived,
    bool? hasImage,
    bool? hasVoice,
    bool? hasPdf,
    String? imagePath,
    String? voicePath,
    String? pdfPath,
    bool clearLocation = false,
    bool clearImagePath = false,
    bool clearVoicePath = false,
    bool clearPdfPath = false,
  }) {
    return Reminder(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      dateTime: dateTime ?? this.dateTime,
      repeat: repeat ?? this.repeat,
      priority: priority ?? this.priority,
      category: category ?? this.category,
      color: color ?? this.color,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      location: clearLocation ? null : (location ?? this.location),
      notificationEnabled: notificationEnabled ?? this.notificationEnabled,
      isCompleted: isCompleted ?? this.isCompleted,
      isArchived: isArchived ?? this.isArchived,
      hasImage: hasImage ?? this.hasImage,
      hasVoice: hasVoice ?? this.hasVoice,
      hasPdf: hasPdf ?? this.hasPdf,
      imagePath: clearImagePath ? null : (imagePath ?? this.imagePath),
      voicePath: clearVoicePath ? null : (voicePath ?? this.voicePath),
      pdfPath: clearPdfPath ? null : (pdfPath ?? this.pdfPath),
    );
  }
}

abstract final class ReminderConstants {
  static const List<Color> colors = [
    Color(0xFF4F46E5),
    Color(0xFF14B8A6),
    Color(0xFFF59E0B),
    Color(0xFFEF4444),
    Color(0xFF8B5CF6),
    Color(0xFFEC4899),
  ];

  static const List<String> categories = [
    'Work',
    'Personal',
    'Health',
    'Shopping',
    'Other',
  ];

  static String priorityLabel(ReminderPriority p) => switch (p) {
        ReminderPriority.low => 'Low',
        ReminderPriority.medium => 'Medium',
        ReminderPriority.high => 'High',
      };

  static String repeatLabel(ReminderRepeat r) => switch (r) {
        ReminderRepeat.none => 'Never',
        ReminderRepeat.daily => 'Daily',
        ReminderRepeat.weekly => 'Weekly',
        ReminderRepeat.monthly => 'Monthly',
        ReminderRepeat.custom => 'Custom',
      };

  static Color priorityColor(ReminderPriority p) => switch (p) {
        ReminderPriority.low => const Color(0xFF14B8A6),
        ReminderPriority.medium => const Color(0xFFF59E0B),
        ReminderPriority.high => const Color(0xFFEF4444),
      };
}
