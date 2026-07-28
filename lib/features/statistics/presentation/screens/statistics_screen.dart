import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/widgets/constrained_content.dart';
import 'package:note_alarm_app/core/widgets/modern_app_bar.dart';
import 'package:note_alarm_app/core/widgets/section_title.dart';
import 'package:note_alarm_app/features/alarm/providers/alarms_provider.dart';
import 'package:note_alarm_app/features/calendar/providers/calendar_provider.dart';
import 'package:note_alarm_app/features/expense/providers/expenses_provider.dart';
import 'package:note_alarm_app/features/habit/providers/habits_provider.dart';
import 'package:note_alarm_app/features/journal/providers/journals_provider.dart';
import 'package:note_alarm_app/features/medicine/providers/medicines_provider.dart';
import 'package:note_alarm_app/features/notes/providers/notes_provider.dart';
import 'package:note_alarm_app/features/pomodoro/providers/pomodoro_provider.dart';
import 'package:note_alarm_app/features/reminder/providers/reminders_provider.dart';
import 'package:note_alarm_app/features/statistics/data/statistics_aggregator.dart';
import 'package:note_alarm_app/features/statistics/models/statistics_models.dart';
import 'package:note_alarm_app/features/statistics/presentation/widgets/statistics_widgets.dart';
import 'package:note_alarm_app/features/todo/providers/tasks_provider.dart';
import 'package:note_alarm_app/routes/route_names.dart';
import 'package:provider/provider.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notes = context.watch<NotesProvider>();
    final reminders = context.watch<RemindersProvider>();
    final alarms = context.watch<AlarmsProvider>();
    final tasks = context.watch<TasksProvider>();
    final habits = context.watch<HabitsProvider>();
    final journals = context.watch<JournalsProvider>();
    final expenses = context.watch<ExpensesProvider>();
    final calendar = context.watch<CalendarProvider>();
    final medicines = context.watch<MedicinesProvider>();
    final pomodoro = context.watch<PomodoroProvider>();

    final overviewStats = [
      ModuleStat(
        label: 'Notes',
        count: notes.totalCount,
        icon: Icons.sticky_note_2_rounded,
        color: AppColors.primary,
      ),
      ModuleStat(
        label: 'Reminders',
        count: reminders.totalCount,
        icon: Icons.notifications_active_rounded,
        color: AppColors.secondary,
      ),
      ModuleStat(
        label: 'Alarms',
        count: alarms.enabledCount,
        icon: Icons.alarm_rounded,
        color: AppColors.accent,
      ),
      ModuleStat(
        label: 'Tasks',
        count: tasks.totalCount,
        icon: Icons.checklist_rounded,
        color: const Color(0xFF6366F1),
      ),
      ModuleStat(
        label: 'Habits',
        count: habits.totalCount,
        icon: Icons.track_changes_rounded,
        color: const Color(0xFFEC4899),
      ),
      ModuleStat(
        label: 'Journal',
        count: journals.totalCount,
        icon: Icons.menu_book_rounded,
        color: const Color(0xFF14B8A6),
      ),
    ];

    final distributionStats = [
      overviewStats[0],
      overviewStats[1],
      overviewStats[3],
      overviewStats[4],
      ModuleStat(
        label: 'Events',
        count: calendar.allEvents.length,
        icon: Icons.event_rounded,
        color: AppColors.error,
      ),
    ];

    // Weekly activity from live notes, tasks, habits, journals, reminders, pomodoro
    final weeklyPoints = StatisticsAggregator.weeklyActivity(
      notes: notes.notes,
      tasks: tasks.tasks,
      habits: habits.habits,
      journals: journals.entries,
      reminders: reminders.reminders,
      pomodoroSessions: pomodoro.allSessions,
    );

    final productivityScore = _score(
      tasks.completedCount,
      habits.completedTodayCount,
      pomodoro.todaySessionCount,
      reminders.completedCount,
    );

    return Scaffold(
      appBar: ModernAppBar(
        title: 'Statistics',
        showGradient: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () =>
              context.canPop() ? context.pop() : context.go(RouteNames.home),
        ),
      ),
      body: ConstrainedContent(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            ProductivityScoreCard(
            score: productivityScore,
            completedTasks: tasks.completedCount,
            completedHabits: habits.completedTodayCount,
            focusSessions: pomodoro.todaySessionCount,
          )
              .animate()
              .fadeIn(duration: 300.ms)
              .slideY(begin: 0.04, end: 0),
          const SizedBox(height: AppSpacing.xl),
          const SectionTitle(title: 'Overview'),
          const SizedBox(height: AppSpacing.sm),
          StatOverviewGrid(stats: overviewStats)
              .animate()
              .fadeIn(delay: 60.ms, duration: 300.ms),
          const SizedBox(height: AppSpacing.xl),
          ProductivityBarChart(points: weeklyPoints)
              .animate()
              .fadeIn(delay: 100.ms, duration: 300.ms),
          const SizedBox(height: AppSpacing.xl),
          ModuleDistributionChart(stats: distributionStats)
              .animate()
              .fadeIn(delay: 140.ms, duration: 300.ms),
          const SizedBox(height: AppSpacing.xl),
          ExpenseStatsCard(
            income: expenses.totalIncome,
            expense: expenses.totalExpense,
            balance: expenses.balance,
            currency: expenses.currency,
            transactionCount: expenses.transactions.length,
          )
              .animate()
              .fadeIn(delay: 180.ms, duration: 300.ms),
          const SizedBox(height: AppSpacing.xl),
          const SectionTitle(title: 'More Insights'),
          const SizedBox(height: AppSpacing.sm),
          _InsightTile(
            icon: Icons.push_pin_rounded,
            label: 'Pinned notes',
            value: '${notes.pinnedCount}',
            color: AppColors.primary,
          ),
          _InsightTile(
            icon: Icons.event_available_rounded,
            label: 'Calendar events',
            value: '${calendar.allEvents.length}',
            color: AppColors.accent,
          ),
          _InsightTile(
            icon: Icons.medication_rounded,
            label: 'Active medicines',
            value: '${medicines.activeCount}',
            color: AppColors.secondary,
          ),
          _InsightTile(
            icon: Icons.timer_rounded,
            label: 'Focus minutes today',
            value: '${pomodoro.todayFocusMinutes}',
            color: const Color(0xFF6366F1),
          ),
            const SizedBox(height: AppSpacing.xxl),
          ],
        ),
      ),
    );
  }

  int _score(
    int completedTasks,
    int completedHabits,
    int focusSessions,
    int completedReminders,
  ) {
    final raw = (completedTasks * 12) +
        (completedHabits * 15) +
        (focusSessions * 10) +
        (completedReminders * 8);
    return raw.clamp(0, 100);
  }
}

class _InsightTile extends StatelessWidget {
  const _InsightTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(AppColors.radius),
          border: Border.all(
            color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.12),
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                label,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ),
            Text(
              value,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: color,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
