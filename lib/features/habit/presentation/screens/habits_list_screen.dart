import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/widgets/animated_fab.dart';
import 'package:note_alarm_app/core/widgets/app_snack_bar.dart';
import 'package:note_alarm_app/core/widgets/modern_app_bar.dart';
import 'package:note_alarm_app/core/widgets/section_title.dart';
import 'package:note_alarm_app/features/habit/presentation/widgets/habit_widgets.dart';
import 'package:note_alarm_app/features/habit/providers/habits_provider.dart';
import 'package:note_alarm_app/routes/route_names.dart';
import 'package:provider/provider.dart';

class HabitsListScreen extends StatelessWidget {
  const HabitsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HabitsProvider>(
      builder: (context, provider, _) {
        final habits = provider.habits;

        return Scaffold(
          appBar: ModernAppBar(
            title: 'Habit Tracker',
            showGradient: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () =>
                  context.canPop() ? context.pop() : context.go(RouteNames.home),
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            children: [
              HabitsSummaryCard(
                completedToday: provider.completedTodayCount,
                totalHabits: provider.totalCount,
                bestStreak: provider.bestStreak,
                overallProgress: provider.todayOverallProgress,
              )
                  .animate()
                  .fadeIn(duration: 300.ms)
                  .slideY(begin: 0.05, end: 0),
              const SizedBox(height: AppSpacing.xl),
              SectionTitle(
                title: 'Your Habits',
                action: Text(
                  '${provider.completedTodayCount}/${provider.totalCount} done',
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              ...habits.asMap().entries.map((entry) {
                final habit = entry.value;
                return Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: HabitCard(
                    habit: habit,
                    onTap: () => context.push('${RouteNames.habit}/${habit.id}'),
                    onIncrement: () => provider.incrementToday(habit.id),
                    onToggle: () => provider.toggleCompleteToday(habit.id),
                  )
                      .animate()
                      .fadeIn(delay: Duration(milliseconds: 50 * entry.key))
                      .slideX(begin: 0.03),
                );
              }),
              const SizedBox(height: AppSpacing.xxl),
            ],
          ),
          floatingActionButton: AnimatedFab(
            onPressed: () => AppSnackBar.show(
              context,
              'Add habit — coming in a future update',
            ),
            tooltip: 'Add Habit',
          ),
        );
      },
    );
  }
}
