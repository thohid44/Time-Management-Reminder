import 'package:flutter/material.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/features/home/models/dashboard_models.dart';

class DashboardProvider extends ChangeNotifier {
  DashboardProvider() {
    _loadDummyData();
  }

  final List<DashboardReminder> _todayReminders = [];
  DashboardAlarm? _upcomingAlarm;
  final List<DashboardTask> _todayTasks = [];
  final List<DashboardNotePreview> _recentNotes = [];
  WeeklyProgress? _weeklyProgress;
  HabitProgress? _habitProgress;
  ExpenseSummary? _expenseSummary;

  List<DashboardReminder> get todayReminders =>
      List.unmodifiable(_todayReminders);

  DashboardAlarm? get upcomingAlarm => _upcomingAlarm;

  List<DashboardTask> get todayTasks => List.unmodifiable(_todayTasks);

  List<DashboardNotePreview> get recentNotes => List.unmodifiable(_recentNotes);

  WeeklyProgress? get weeklyProgress => _weeklyProgress;

  HabitProgress? get habitProgress => _habitProgress;

  ExpenseSummary? get expenseSummary => _expenseSummary;

  int get totalNotes => 24;
  int get activeAlarms => 3;
  int get pinnedNotes => 5;

  void _loadDummyData() {
    _todayReminders.addAll([
      const DashboardReminder(
        id: 'r1',
        title: 'Team standup meeting',
        time: TimeOfDay(hour: 9, minute: 30),
        priority: 'High',
      ),
      const DashboardReminder(
        id: 'r2',
        title: 'Submit project report',
        time: TimeOfDay(hour: 14, minute: 0),
        priority: 'Medium',
      ),
      const DashboardReminder(
        id: 'r3',
        title: 'Call with client',
        time: TimeOfDay(hour: 17, minute: 30),
        priority: 'Low',
        isCompleted: true,
      ),
    ]);

    _upcomingAlarm = const DashboardAlarm(
      id: 'a1',
      label: 'Wake up & workout',
      time: TimeOfDay(hour: 6, minute: 0),
      repeatLabel: 'Mon–Fri',
    );

    _todayTasks.addAll([
      const DashboardTask(
        id: 't1',
        title: 'Design dashboard UI',
        priority: 'High',
        dueTime: '11:00 AM',
        progress: 0.75,
      ),
      const DashboardTask(
        id: 't2',
        title: 'Review pull requests',
        priority: 'Medium',
        dueTime: '2:00 PM',
        progress: 0.3,
      ),
      const DashboardTask(
        id: 't3',
        title: 'Update documentation',
        priority: 'Low',
        dueTime: '5:00 PM',
        isCompleted: true,
        progress: 1,
      ),
    ]);

    _recentNotes.addAll([
      DashboardNotePreview(
        id: 'n1',
        title: 'Product roadmap ideas',
        preview: 'Q3 features: habit tracker, expense module...',
        color: AppColors.primary,
        updatedAt: DateTime.now().subtract(const Duration(hours: 2)),
        isPinned: true,
      ),
      DashboardNotePreview(
        id: 'n2',
        title: 'Meeting notes',
        preview: 'Action items from sprint planning session.',
        color: AppColors.secondary,
        updatedAt: DateTime.now().subtract(const Duration(hours: 5)),
      ),
      DashboardNotePreview(
        id: 'n3',
        title: 'Grocery list',
        preview: 'Milk, eggs, bread, coffee beans...',
        color: AppColors.accent,
        updatedAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      DashboardNotePreview(
        id: 'n4',
        title: 'Book recommendations',
        preview: 'Atomic Habits, Deep Work, The Pragmatic Programmer',
        color: const Color(0xFFEC4899),
        updatedAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
      DashboardNotePreview(
        id: 'n5',
        title: 'Travel checklist',
        preview: 'Passport, charger, headphones, notebook...',
        color: const Color(0xFF8B5CF6),
        updatedAt: DateTime.now().subtract(const Duration(days: 3)),
      ),
    ]);

    _weeklyProgress = const WeeklyProgress(
      completedTasks: 12,
      totalTasks: 18,
      completedReminders: 8,
      totalReminders: 10,
    );

    _habitProgress = const HabitProgress(
      completedToday: 3,
      totalHabits: 5,
      bestStreak: 14,
    );

    _expenseSummary = const ExpenseSummary(
      income: 4500,
      expense: 2180,
      currency: '\$',
    );

    notifyListeners();
  }
}
