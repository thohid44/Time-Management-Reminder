import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/widgets/modern_app_bar.dart';
import 'package:note_alarm_app/core/widgets/section_title.dart';
import 'package:note_alarm_app/features/pomodoro/presentation/widgets/pomodoro_widgets.dart';
import 'package:note_alarm_app/features/pomodoro/providers/pomodoro_provider.dart';
import 'package:note_alarm_app/routes/route_names.dart';
import 'package:provider/provider.dart';

class PomodoroScreen extends StatelessWidget {
  const PomodoroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<PomodoroProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          appBar: ModernAppBar(
            title: 'Pomodoro',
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
              PhaseIndicator(
                phase: provider.currentPhase,
                completedFocusCount: provider.completedFocusCount,
              )
                  .animate()
                  .fadeIn(duration: 300.ms)
                  .slideY(begin: 0.04, end: 0),
              const SizedBox(height: AppSpacing.xl),
              Center(
                child: CircularTimer(
                  progress: provider.progress,
                  label: provider.remainingLabel,
                  phase: provider.currentPhase,
                )
                    .animate()
                    .fadeIn(delay: 80.ms, duration: 350.ms)
                    .scale(begin: const Offset(0.95, 0.95)),
              ),
              const SizedBox(height: AppSpacing.xl),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  OutlinedButton.icon(
                    onPressed: provider.reset,
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text('Reset'),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  FilledButton.icon(
                    onPressed: provider.isRunning
                        ? provider.pause
                        : provider.start,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.xl,
                        vertical: AppSpacing.md,
                      ),
                    ),
                    icon: Icon(
                      provider.isRunning
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                    ),
                    label: Text(provider.isRunning ? 'Pause' : 'Start'),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  OutlinedButton.icon(
                    onPressed: provider.skipPhase,
                    icon: const Icon(Icons.skip_next_rounded),
                    label: const Text('Skip'),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              SessionStatsCard(
                sessionCount: provider.todaySessionCount,
                focusMinutes: provider.todayFocusMinutes,
                completedFocusCount: provider.completedFocusCount,
              ),
              const SizedBox(height: AppSpacing.xl),
              DurationSelector(
                label: 'Focus duration',
                value: provider.focusDuration ~/ 60,
                options: const [15, 25, 40, 50],
                enabled: !provider.isRunning,
                onChanged: provider.setFocusMinutes,
              ),
              const SizedBox(height: AppSpacing.lg),
              DurationSelector(
                label: 'Short break',
                value: provider.breakDuration ~/ 60,
                options: const [5, 10, 15],
                enabled: !provider.isRunning,
                onChanged: provider.setBreakMinutes,
              ),
              if (provider.todaySessions.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.xl),
                const SectionTitle(title: 'Completed Sessions'),
                const SizedBox(height: AppSpacing.sm),
                ...provider.todaySessions.take(5).map((session) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: Container(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardTheme.color,
                        borderRadius: BorderRadius.circular(AppColors.radius),
                        border: Border.all(
                          color: Theme.of(context)
                              .colorScheme
                              .outline
                              .withValues(alpha: 0.12),
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.timer_rounded,
                              color: AppColors.primary,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${session.focusMinutes} min focus',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(fontWeight: FontWeight.w600),
                                ),
                                Text(
                                  DateFormat.jm().format(session.completedAt),
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSurface
                                            .withValues(alpha: 0.5),
                                      ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.check_circle_rounded,
                            color: AppColors.success,
                            size: 20,
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
              const SizedBox(height: AppSpacing.xxl),
            ],
          ),
        );
      },
    );
  }
}
