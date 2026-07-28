import 'dart:async';

import 'package:flutter/material.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/features/habit/data/habit_repository.dart';
import 'package:note_alarm_app/features/habit/models/habit_model.dart';
import 'package:uuid/uuid.dart';

class HabitsProvider extends ChangeNotifier {
  HabitsProvider({
    List<Habit>? initialHabits,
    HabitRepository? repository,
  }) : _repository = repository {
    if (initialHabits != null) {
      _habits.addAll(initialHabits.map(_normalizeForToday));
    } else if (repository == null) {
      _habits.addAll(_seedHabits);
    }
  }

  static const _uuid = Uuid();

  final HabitRepository? _repository;
  final List<Habit> _habits = [];
  String? _errorMessage;

  String? get errorMessage => _errorMessage;

  Future<void> load() async {
    final repo = _repository;
    if (repo == null) return;
    final result = await repo.getAll();
    result.when(
      success: (items) {
        _habits
          ..clear()
          ..addAll(items.map(_normalizeForToday));
        notifyListeners();
      },
      failure: (failure) {
        _errorMessage = failure.message;
        notifyListeners();
      },
    );
  }

  List<Habit> get habits => List.unmodifiable(_habits);

  int get totalCount => _habits.length;

  int get completedTodayCount =>
      _habits.where((h) => h.isCompletedToday).length;

  double get todayOverallProgress {
    if (_habits.isEmpty) return 0;
    final sum = _habits.fold<double>(0, (s, h) => s + h.todayProgress);
    return sum / _habits.length;
  }

  int get bestStreak {
    if (_habits.isEmpty) return 0;
    return _habits
        .map((h) => h.bestStreak > h.weeklyStreak ? h.bestStreak : h.weeklyStreak)
        .reduce((a, b) => a > b ? a : b);
  }

  int get averageCurrentStreak {
    if (_habits.isEmpty) return 0;
    final sum = _habits.fold<int>(0, (s, h) => s + h.weeklyStreak);
    return (sum / _habits.length).round();
  }

  Habit? getById(String id) {
    try {
      return _habits.firstWhere((h) => h.id == id);
    } catch (_) {
      return null;
    }
  }

  Habit createHabit({
    required String name,
    required IconData icon,
    required Color color,
    int targetPerDay = 1,
    HabitFrequency frequency = HabitFrequency.daily,
  }) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final habit = Habit(
      id: _uuid.v4(),
      name: name,
      icon: icon,
      color: color,
      todayCount: 0,
      targetPerDay: targetPerDay,
      weeklyStreak: 0,
      bestStreak: 0,
      monthlyProgress: 0,
      weeklyCompletion: List.filled(7, 0),
      frequency: frequency,
      createdAt: now,
      updatedAt: now,
      lastTrackedDate: today,
    );
    _habits.add(habit);
    notifyListeners();
    unawaited(_persist(habit));
    return habit;
  }

  void updateHabit(Habit habit) {
    final index = _habits.indexWhere((h) => h.id == habit.id);
    if (index == -1) return;
    final updated = habit.copyWith(updatedAt: DateTime.now());
    _habits[index] = updated;
    notifyListeners();
    unawaited(_persist(updated));
  }

  void deleteHabit(String id) {
    _habits.removeWhere((h) => h.id == id);
    notifyListeners();
    unawaited(_deletePersisted(id));
  }

  void incrementToday(String id) {
    final habit = getById(id);
    if (habit == null || habit.todayCount >= habit.targetPerDay) return;
    _applyTodayUpdate(habit, habit.todayCount + 1);
  }

  void decrementToday(String id) {
    final habit = getById(id);
    if (habit == null || habit.todayCount <= 0) return;
    _applyTodayUpdate(habit, habit.todayCount - 1);
  }

  void toggleCompleteToday(String id) {
    final habit = getById(id);
    if (habit == null) return;
    if (habit.isCompletedToday) {
      _applyTodayUpdate(habit, 0);
    } else {
      _applyTodayUpdate(habit, habit.targetPerDay);
    }
  }

  void _applyTodayUpdate(Habit habit, int newCount) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final weekdayIndex = (today.weekday - 1).clamp(0, 6);

    final weekly = List<double>.from(habit.weeklyCompletion);
    while (weekly.length < 7) {
      weekly.add(0);
    }
    final progress =
        habit.targetPerDay <= 0 ? 0.0 : (newCount / habit.targetPerDay).clamp(0.0, 1.0);
    weekly[weekdayIndex] = progress;

    final wasComplete = habit.isCompletedToday;
    final isComplete = progress >= 1;

    var streak = habit.weeklyStreak;
    if (!wasComplete && isComplete) {
      streak += 1;
    } else if (wasComplete && !isComplete && streak > 0) {
      streak -= 1;
    }

    final best = streak > habit.bestStreak ? streak : habit.bestStreak;
    final monthly = weekly.isEmpty
        ? 0.0
        : weekly.reduce((a, b) => a + b) / weekly.length;

    _updateHabit(
      habit.copyWith(
        todayCount: newCount,
        weeklyStreak: streak,
        bestStreak: best,
        monthlyProgress: monthly.clamp(0.0, 1.0),
        weeklyCompletion: weekly,
        lastTrackedDate: today,
        updatedAt: now,
      ),
    );
  }

  void _updateHabit(Habit habit) {
    final index = _habits.indexWhere((h) => h.id == habit.id);
    if (index == -1) return;
    _habits[index] = habit;
    notifyListeners();
    unawaited(_persist(habit));
  }

  Habit _normalizeForToday(Habit habit) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final last = habit.lastTrackedDate;
    if (last == null) {
      return habit.copyWith(lastTrackedDate: today);
    }
    final lastDay = DateTime(last.year, last.month, last.day);
    if (lastDay == today) return habit;
    return habit.copyWith(todayCount: 0, lastTrackedDate: today);
  }

  Future<void> _persist(Habit habit) async {
    final repo = _repository;
    if (repo == null) return;
    final result = await repo.upsert(habit);
    result.when(
      success: (_) {},
      failure: (failure) {
        _errorMessage = failure.message;
        notifyListeners();
      },
    );
  }

  Future<void> _deletePersisted(String id) async {
    final repo = _repository;
    if (repo == null) return;
    final result = await repo.delete(id);
    result.when(
      success: (_) {},
      failure: (failure) {
        _errorMessage = failure.message;
        notifyListeners();
      },
    );
  }

  static final List<Habit> _seedHabits = [
    Habit(
      id: 'habit-1',
      name: 'Drink Water',
      icon: Icons.water_drop_rounded,
      color: AppColors.secondary,
      todayCount: 5,
      targetPerDay: 8,
      weeklyStreak: 12,
      bestStreak: 12,
      monthlyProgress: 0.82,
      weeklyCompletion: [1, 1, 0.75, 1, 0.5, 1, 0.625],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      lastTrackedDate: DateTime.now(),
    ),
    Habit(
      id: 'habit-2',
      name: 'Morning Exercise',
      icon: Icons.fitness_center_rounded,
      color: AppColors.primary,
      todayCount: 1,
      targetPerDay: 1,
      weeklyStreak: 7,
      bestStreak: 14,
      monthlyProgress: 0.9,
      weeklyCompletion: [1, 1, 1, 1, 1, 0, 1],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      lastTrackedDate: DateTime.now(),
    ),
    Habit(
      id: 'habit-3',
      name: 'Read 30 Minutes',
      icon: Icons.menu_book_rounded,
      color: AppColors.accent,
      todayCount: 0,
      targetPerDay: 1,
      weeklyStreak: 3,
      bestStreak: 9,
      monthlyProgress: 0.55,
      weeklyCompletion: [1, 0, 1, 0, 1, 0, 0],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      lastTrackedDate: DateTime.now(),
    ),
    Habit(
      id: 'habit-4',
      name: 'Meditation',
      icon: Icons.self_improvement_rounded,
      color: const Color(0xFF8B5CF6),
      todayCount: 1,
      targetPerDay: 1,
      weeklyStreak: 21,
      bestStreak: 21,
      monthlyProgress: 0.95,
      weeklyCompletion: [1, 1, 1, 1, 1, 1, 1],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      lastTrackedDate: DateTime.now(),
    ),
    Habit(
      id: 'habit-5',
      name: 'No Added Sugar',
      icon: Icons.no_food_rounded,
      color: AppColors.error,
      todayCount: 0,
      targetPerDay: 1,
      weeklyStreak: 2,
      bestStreak: 5,
      monthlyProgress: 0.4,
      weeklyCompletion: [1, 0, 0, 1, 0, 0, 0],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      lastTrackedDate: DateTime.now(),
    ),
  ];
}
