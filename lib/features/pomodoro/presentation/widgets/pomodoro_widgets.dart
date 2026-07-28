import 'package:flutter/material.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/widgets/glass_card.dart';
import 'package:note_alarm_app/features/pomodoro/models/pomodoro_model.dart';

class CircularTimer extends StatelessWidget {
  const CircularTimer({
    super.key,
    required this.progress,
    required this.label,
    required this.phase,
    this.size = 260,
  });

  final double progress;
  final String label;
  final PomodoroPhase phase;
  final double size;

  Color get _color {
    switch (phase) {
      case PomodoroPhase.focus:
        return AppColors.primary;
      case PomodoroPhase.shortBreak:
        return AppColors.secondary;
      case PomodoroPhase.longBreak:
        return AppColors.accent;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              value: progress.clamp(0, 1),
              strokeWidth: 12,
              backgroundColor: _color.withValues(alpha: 0.12),
              color: _color,
              strokeCap: StrokeCap.round,
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.5,
                      color: _color,
                    ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                PomodoroConstants.phaseLabel(phase),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withValues(alpha: 0.6),
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class PhaseIndicator extends StatelessWidget {
  const PhaseIndicator({
    super.key,
    required this.phase,
    required this.completedFocusCount,
  });

  final PomodoroPhase phase;
  final int completedFocusCount;

  @override
  Widget build(BuildContext context) {
    final color = switch (phase) {
      PomodoroPhase.focus => AppColors.primary,
      PomodoroPhase.shortBreak => AppColors.secondary,
      PomodoroPhase.longBreak => AppColors.accent,
    };

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(AppColors.radius),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                switch (phase) {
                  PomodoroPhase.focus => Icons.psychology_rounded,
                  PomodoroPhase.shortBreak => Icons.coffee_rounded,
                  PomodoroPhase.longBreak => Icons.self_improvement_rounded,
                },
                color: color,
                size: 20,
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                PomodoroConstants.phaseHint(phase),
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: color,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            PomodoroConstants.sessionsUntilLongBreak,
            (index) {
              final filled = index <
                  (completedFocusCount %
                      PomodoroConstants.sessionsUntilLongBreak);
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: filled
                      ? AppColors.primary
                      : AppColors.primary.withValues(alpha: 0.2),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class SessionStatsCard extends StatelessWidget {
  const SessionStatsCard({
    super.key,
    required this.sessionCount,
    required this.focusMinutes,
    required this.completedFocusCount,
  });

  final int sessionCount;
  final int focusMinutes;
  final int completedFocusCount;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Today\'s Focus',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Expanded(
                child: _StatTile(
                  icon: Icons.check_circle_outline_rounded,
                  label: 'Sessions',
                  value: '$sessionCount',
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: _StatTile(
                  icon: Icons.schedule_rounded,
                  label: 'Minutes',
                  value: '$focusMinutes',
                  color: AppColors.secondary,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: _StatTile(
                  icon: Icons.local_fire_department_rounded,
                  label: 'Streak',
                  value: '$completedFocusCount',
                  color: AppColors.accent,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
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
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: AppSpacing.sm),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: color,
                ),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Theme.of(context)
                      .colorScheme
                      .onSurface
                      .withValues(alpha: 0.55),
                ),
          ),
        ],
      ),
    );
  }
}

class DurationSelector extends StatelessWidget {
  const DurationSelector({
    super.key,
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
    this.enabled = true,
  });

  final String label;
  final int value;
  final List<int> options;
  final ValueChanged<int> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          children: options.map((minutes) {
            final selected = minutes == value;
            return ChoiceChip(
              label: Text('$minutes min'),
              selected: selected,
              onSelected: enabled ? (_) => onChanged(minutes) : null,
              selectedColor: AppColors.primary.withValues(alpha: 0.15),
            );
          }).toList(),
        ),
      ],
    );
  }
}
