import 'package:flutter/material.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';

enum MedicineTimeSlot { morning, afternoon, night }

enum MealTiming { beforeMeal, afterMeal, withMeal, anytime }

class Medicine {
  const Medicine({
    required this.id,
    required this.name,
    required this.dosage,
    required this.times,
    required this.mealTiming,
    this.isActive = true,
    this.notes,
    required this.createdAt,
  });

  final String id;
  final String name;
  final String dosage;
  final Set<MedicineTimeSlot> times;
  final MealTiming mealTiming;
  final bool isActive;
  final String? notes;
  final DateTime createdAt;

  bool hasTimeSlot(MedicineTimeSlot slot) => times.contains(slot);

  String get mealTimingLabel => MedicineConstants.mealTimingLabel(mealTiming);

  String get timesLabel {
    if (times.isEmpty) return 'No schedule';
    final ordered = MedicineTimeSlot.values.where(times.contains);
    return ordered.map(MedicineConstants.timeSlotLabel).join(', ');
  }

  Medicine copyWith({
    String? id,
    String? name,
    String? dosage,
    Set<MedicineTimeSlot>? times,
    MealTiming? mealTiming,
    bool? isActive,
    String? notes,
    DateTime? createdAt,
    bool clearNotes = false,
  }) {
    return Medicine(
      id: id ?? this.id,
      name: name ?? this.name,
      dosage: dosage ?? this.dosage,
      times: times ?? this.times,
      mealTiming: mealTiming ?? this.mealTiming,
      isActive: isActive ?? this.isActive,
      notes: clearNotes ? null : (notes ?? this.notes),
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

abstract final class MedicineConstants {
  static String timeSlotLabel(MedicineTimeSlot slot) {
    switch (slot) {
      case MedicineTimeSlot.morning:
        return 'Morning';
      case MedicineTimeSlot.afternoon:
        return 'Afternoon';
      case MedicineTimeSlot.night:
        return 'Night';
    }
  }

  static String timeSlotSubtitle(MedicineTimeSlot slot) {
    switch (slot) {
      case MedicineTimeSlot.morning:
        return '6:00 AM – 11:00 AM';
      case MedicineTimeSlot.afternoon:
        return '12:00 PM – 5:00 PM';
      case MedicineTimeSlot.night:
        return '6:00 PM – 10:00 PM';
    }
  }

  static IconData timeSlotIcon(MedicineTimeSlot slot) {
    switch (slot) {
      case MedicineTimeSlot.morning:
        return Icons.wb_sunny_rounded;
      case MedicineTimeSlot.afternoon:
        return Icons.wb_cloudy_rounded;
      case MedicineTimeSlot.night:
        return Icons.nights_stay_rounded;
    }
  }

  static Color timeSlotColor(MedicineTimeSlot slot) {
    switch (slot) {
      case MedicineTimeSlot.morning:
        return AppColors.accent;
      case MedicineTimeSlot.afternoon:
        return AppColors.primary;
      case MedicineTimeSlot.night:
        return const Color(0xFF6366F1);
    }
  }

  static String mealTimingLabel(MealTiming timing) {
    switch (timing) {
      case MealTiming.beforeMeal:
        return 'Before meal';
      case MealTiming.afterMeal:
        return 'After meal';
      case MealTiming.withMeal:
        return 'With meal';
      case MealTiming.anytime:
        return 'Anytime';
    }
  }

  static IconData mealTimingIcon(MealTiming timing) {
    switch (timing) {
      case MealTiming.beforeMeal:
        return Icons.restaurant_outlined;
      case MealTiming.afterMeal:
        return Icons.dinner_dining_rounded;
      case MealTiming.withMeal:
        return Icons.lunch_dining_rounded;
      case MealTiming.anytime:
        return Icons.schedule_rounded;
    }
  }
}
