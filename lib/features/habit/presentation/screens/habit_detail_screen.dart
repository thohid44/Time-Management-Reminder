import 'package:flutter/material.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/widgets/glass_card.dart';
import 'package:note_alarm_app/core/widgets/modern_app_bar.dart';
import 'package:note_alarm_app/features/habit/presentation/widgets/habit_widgets.dart';
import 'package:note_alarm_app/features/habit/providers/habits_provider.dart';
import 'package:provider/provider.dart';

class HabitDetailScreen extends StatelessWidget {
  const HabitDetailScreen({super.key, required this.habitId});

  final String habitId;

  @override
  Widget build(BuildContext context) {
    final habit = context.watch<HabitsProvider>().getById(habitId);
    final provider = context.read<HabitsProvider>();

    if (habit == null) {
      return Scaffold(
        appBar: ModernAppBar(title: 'Habit not found'),
        body: const Center(child: Text('This habit no longer exists.')),
      );
    }

    return Scaffold(
      appBar: ModernAppBar(
        title: habit.name,
        showGradient: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          GlassCard(
            child: Column(
              children: [
                CircularProgressRing(
                  progress: habit.todayProgress,
                  color: habit.color,
                  size: 140,
                  strokeWidth: 10,
                  center: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(habit.icon, color: habit.color, size: 36),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        '${(habit.todayProgress * 100).round()}%',
                        style:
                            Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: habit.color,
                                ),
                      ),
                      Text(
                        habit.todayLabel,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurface
                                  .withValues(alpha: 0.6),
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton.outlined(
                      onPressed: habit.todayCount > 0
                          ? () => provider.decrementToday(habit.id)
                          : null,
                      icon: const Icon(Icons.remove_rounded),
                    ),
                    const SizedBox(width: AppSpacing.lg),
                    FilledButton.icon(
                      onPressed: habit.isCompletedToday
                          ? () => provider.toggleCompleteToday(habit.id)
                          : () => provider.incrementToday(habit.id),
                      style: FilledButton.styleFrom(
                        backgroundColor: habit.color,
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.xl,
                          vertical: AppSpacing.md,
                        ),
                      ),
                      icon: Icon(
                        habit.isCompletedToday
                            ? Icons.check_rounded
                            : Icons.add_rounded,
                      ),
                      label: Text(
                        habit.isCompletedToday ? 'Completed' : 'Log Progress',
                      ),
                    ),
                    const SizedBox(width: AppSpacing.lg),
                    IconButton.outlined(
                      onPressed: !habit.isCompletedToday
                          ? () => provider.incrementToday(habit.id)
                          : null,
                      icon: const Icon(Icons.add_rounded),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Expanded(
                child: _StatTile(
                  label: 'Weekly Streak',
                  value: '${habit.weeklyStreak} days',
                  icon: Icons.local_fire_department_rounded,
                  color: AppColors.accent,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: _StatTile(
                  label: 'Monthly',
                  value: '${(habit.monthlyProgress * 100).round()}%',
                  icon: Icons.calendar_month_rounded,
                  color: habit.color,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          WeeklyChartPlaceholder(
            values: habit.weeklyCompletion,
            color: habit.color,
          ),
          const SizedBox(height: AppSpacing.lg),
          GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Daily Target',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  habit.targetPerDay <= 1
                      ? 'Complete once per day'
                      : 'Complete ${habit.targetPerDay} times per day',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withValues(alpha: 0.7),
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(AppColors.radius),
        border: Border.all(
          color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.12),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: AppSpacing.sm),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context)
                      .colorScheme
                      .onSurface
                      .withValues(alpha: 0.6),
                ),
          ),
        ],
      ),
    );
  }
}
