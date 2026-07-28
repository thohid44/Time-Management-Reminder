import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/extensions/context_extensions.dart';
import 'package:note_alarm_app/core/utils/date_utils.dart';
import 'package:note_alarm_app/core/utils/responsive_helper.dart';
import 'package:note_alarm_app/core/widgets/animated_fab.dart';
import 'package:note_alarm_app/core/widgets/constrained_content.dart';
import 'package:note_alarm_app/core/widgets/search_field.dart';
import 'package:note_alarm_app/features/alarm/providers/alarms_provider.dart';
import 'package:note_alarm_app/features/expense/providers/expenses_provider.dart';
import 'package:note_alarm_app/features/habit/providers/habits_provider.dart';
import 'package:note_alarm_app/features/home/models/dashboard_models.dart';
import 'package:note_alarm_app/features/home/presentation/widgets/dashboard_alarm_card.dart';
import 'package:note_alarm_app/features/home/presentation/widgets/dashboard_reminder_card.dart';
import 'package:note_alarm_app/features/home/presentation/widgets/dashboard_summary_cards.dart';
import 'package:note_alarm_app/features/home/presentation/widgets/dashboard_tasks_card.dart';
import 'package:note_alarm_app/features/home/presentation/widgets/quick_action_button.dart';
import 'package:note_alarm_app/features/home/presentation/widgets/recent_notes_list.dart';
import 'package:note_alarm_app/features/notes/providers/notes_provider.dart';
import 'package:note_alarm_app/features/reminder/models/reminder_model.dart';
import 'package:note_alarm_app/features/reminder/providers/reminders_provider.dart';
import 'package:note_alarm_app/features/settings/providers/settings_provider.dart';
import 'package:note_alarm_app/features/todo/providers/tasks_provider.dart';
import 'package:note_alarm_app/routes/route_names.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notes = context.watch<NotesProvider>();
    final reminders = context.watch<RemindersProvider>();
    final alarms = context.watch<AlarmsProvider>();
    final tasks = context.watch<TasksProvider>();
    final habits = context.watch<HabitsProvider>();
    final expenses = context.watch<ExpensesProvider>();

    final nextAlarm = alarms.nextEnabledAlarm;
    final upcomingDashboardAlarm = nextAlarm == null
        ? null
        : DashboardAlarm(
            id: nextAlarm.id,
            label: nextAlarm.label,
            time: nextAlarm.time,
            repeatLabel: nextAlarm.repeatLabel,
          );

    final dashboardReminders = reminders.todayReminders
        .map(
          (r) => DashboardReminder(
            id: r.id,
            title: r.title,
            time: r.time,
            priority: ReminderConstants.priorityLabel(r.priority),
            isCompleted: r.isCompleted,
          ),
        )
        .toList();

    final dashboardTasks = tasks.todayTasks
        .map(
          (t) => DashboardTask(
            id: t.id,
            title: t.title,
            priority: t.priorityLabel,
            dueTime: t.dueTimeLabel,
            isCompleted: t.isCompleted,
            progress: t.progress,
          ),
        )
        .toList();

    final recentNotes = notes.recentNotes
        .map(
          (n) => DashboardNotePreview(
            id: n.id,
            title: n.title,
            preview: n.preview,
            color: n.color,
            updatedAt: n.updatedAt,
            isPinned: n.isPinned,
          ),
        )
        .toList();

    final weeklyProgress = WeeklyProgress(
      completedTasks: tasks.completedCount,
      totalTasks: tasks.totalCount,
      completedReminders: reminders.completedCount,
      totalReminders: reminders.totalCount,
    );

    final habitProgress = HabitProgress(
      completedToday: habits.completedTodayCount,
      totalHabits: habits.totalCount,
      bestStreak: habits.bestStreak,
    );

    final expenseSummary = ExpenseSummary(
      income: expenses.totalIncome,
      expense: expenses.totalExpense,
      currency: expenses.currency,
    );

    final isTablet = ResponsiveHelper.isTablet(context);

    return Stack(
      children: [
        CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _DashboardHeader()),
            SliverPadding(
              padding: context.contentPadding.copyWith(top: 0),
              sliver: SliverToBoxAdapter(
                child: ConstrainedContent(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _animatedSection(
                        0,
                        SearchField(
                          hint: 'Search notes, reminders, tasks...',
                          onTap: () => context.push(RouteNames.search),
                          readOnly: true,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      _animatedSection(
                        1,
                        DashboardStatsRow(
                          notesCount: notes.totalCount,
                          alarmsCount: alarms.enabledCount,
                          pinnedCount: notes.pinnedCount,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      _animatedSection(2, const _QuickActionsRow()),
                      const SizedBox(height: AppSpacing.xl),
                      if (upcomingDashboardAlarm != null) ...[
                        _animatedSection(
                          3,
                          DashboardAlarmCard(
                            alarm: upcomingDashboardAlarm,
                            onTap: () => context.push(RouteNames.alarm),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                      ],
                      _animatedSection(
                        4,
                        DashboardReminderCard(
                          reminders: dashboardReminders,
                          onTap: (r) => context.push(
                            '${RouteNames.reminder}/${r.id}',
                          ),
                          onViewAll: () => context.go(RouteNames.reminder),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      _animatedSection(
                        5,
                        DashboardTasksCard(
                          tasks: dashboardTasks,
                          onTap: (t) => context.push(
                            '${RouteNames.todo}/${t.id}/edit',
                          ),
                          onViewAll: () => context.push(RouteNames.todo),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      _animatedSection(
                        6,
                        RecentNotesList(
                          notes: recentNotes,
                          onNoteTap: (n) =>
                              context.push('${RouteNames.notes}/${n.id}'),
                          onViewAll: () => context.go(RouteNames.notes),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      _animatedSection(
                        7,
                        WeeklyProgressCard(
                          progress: weeklyProgress,
                          onTap: () => context.push(RouteNames.statistics),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      if (isTablet)
                        _animatedSection(
                          8,
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: HabitProgressCard(
                                  progress: habitProgress,
                                  onTap: () => context.push(RouteNames.habit),
                                ),
                              ),
                              const SizedBox(width: AppSpacing.lg),
                              Expanded(
                                child: ExpenseSummaryCard(
                                  summary: expenseSummary,
                                  onTap: () =>
                                      context.push(RouteNames.expense),
                                ),
                              ),
                            ],
                          ),
                        )
                      else ...[
                        _animatedSection(
                          8,
                          HabitProgressCard(
                            progress: habitProgress,
                            onTap: () => context.push(RouteNames.habit),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        _animatedSection(
                          9,
                          ExpenseSummaryCard(
                            summary: expenseSummary,
                            onTap: () => context.push(RouteNames.expense),
                          ),
                        ),
                      ],
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        Positioned(
          right: AppSpacing.lg,
          bottom: AppSpacing.lg,
          child: Semantics(
            label: 'Quick create',
            child: ExpandableFab(
              actions: [
                ExpandableFabAction(
                  label: 'New Note',
                  icon: Icons.note_add_rounded,
                  onPressed: () => context.push(RouteNames.notesCreate),
                ),
                ExpandableFabAction(
                  label: 'New Reminder',
                  icon: Icons.add_alert_rounded,
                  onPressed: () => context.push(RouteNames.reminderCreate),
                ),
                ExpandableFabAction(
                  label: 'New Alarm',
                  icon: Icons.alarm_add_rounded,
                  onPressed: () => context.push(RouteNames.alarmCreate),
                ),
                ExpandableFabAction(
                  label: 'New Task',
                  icon: Icons.add_task_rounded,
                  onPressed: () => context.push(RouteNames.todoCreate),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _animatedSection(int index, Widget child) {
    return child
        .animate()
        .fadeIn(
          delay: Duration(milliseconds: 50 * index),
          duration: 350.ms,
        )
        .slideY(begin: 0.06, end: 0, curve: Curves.easeOutCubic);
  }
}

class _DashboardHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final userName = context.watch<SettingsProvider>().userName;
    final firstName = userName.split(' ').first;

    return Container(
      decoration: const BoxDecoration(
        gradient: AppColors.headerGradient,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(AppColors.radius),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            4,
            ResponsiveHelper.isCompactHeight(context) ? 4 : 8,
            AppSpacing.lg,
            ResponsiveHelper.isCompactHeight(context)
                ? AppSpacing.lg
                : AppSpacing.xl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Semantics(
                    label: 'Open menu',
                    button: true,
                    child: IconButton(
                      icon: const Icon(Icons.menu_rounded),
                      constraints: const BoxConstraints(
                        minWidth: ResponsiveHelper.minTouchTarget,
                        minHeight: ResponsiveHelper.minTouchTarget,
                      ),
                      onPressed: () => Scaffold.of(context).openDrawer(),
                    ),
                  ),
                  const Spacer(),
                  Semantics(
                    label: 'Open reminders',
                    button: true,
                    child: IconButton(
                      icon: const Icon(Icons.notifications_outlined),
                      constraints: const BoxConstraints(
                        minWidth: ResponsiveHelper.minTouchTarget,
                        minHeight: ResponsiveHelper.minTouchTarget,
                      ),
                      onPressed: () => context.go(RouteNames.reminder),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${DateUtilsHelper.greeting()},',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: context.colorScheme.onSurface
                                .withValues(alpha: 0.7),
                          ),
                    ),
                    Text(
                      firstName,
                      style:
                          Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                                fontSize: ResponsiveHelper.isCompactHeight(
                                  context,
                                )
                                    ? 22
                                    : null,
                              ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today_rounded,
                          size: 14,
                          color: AppColors.primary.withValues(alpha: 0.8),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          DateUtilsHelper.formatTodayDate(),
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: context.colorScheme.onSurface
                                        .withValues(alpha: 0.6),
                                  ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickActionsRow extends StatelessWidget {
  const _QuickActionsRow();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          QuickActionButton(
            label: 'New Note',
            icon: Icons.note_add_rounded,
            color: AppColors.primary,
            onTap: () => context.push(RouteNames.notesCreate),
          ),
          QuickActionButton(
            label: 'Reminder',
            icon: Icons.add_alert_rounded,
            color: AppColors.secondary,
            onTap: () => context.push(RouteNames.reminderCreate),
          ),
          QuickActionButton(
            label: 'Alarm',
            icon: Icons.alarm_add_rounded,
            color: AppColors.accent,
            onTap: () => context.push(RouteNames.alarmCreate),
          ),
          QuickActionButton(
            label: 'Task',
            icon: Icons.add_task_rounded,
            color: const Color(0xFFEC4899),
            onTap: () => context.push(RouteNames.todoCreate),
          ),
        ],
      ),
    );
  }
}
