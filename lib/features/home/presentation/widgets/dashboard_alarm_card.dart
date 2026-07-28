import 'package:flutter/material.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/utils/date_utils.dart';
import 'package:note_alarm_app/core/widgets/glass_card.dart';
import 'package:note_alarm_app/features/home/models/dashboard_models.dart';

class DashboardAlarmCard extends StatelessWidget {
  const DashboardAlarmCard({
    super.key,
    required this.alarm,
    required this.onTap,
  });

  final DashboardAlarm alarm;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.accent.withValues(alpha: 0.8),
                  AppColors.accent,
                ],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  DateUtilsHelper.formatTime(alarm.time),
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Upcoming Alarm',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: AppColors.accent,
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  alarm.label,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                Text(
                  alarm.repeatLabel,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withValues(alpha: 0.55),
                      ),
                ),
              ],
            ),
          ),
          Icon(
            alarm.isEnabled
                ? Icons.alarm_on_rounded
                : Icons.alarm_off_rounded,
            color: alarm.isEnabled ? AppColors.accent : Colors.grey,
          ),
        ],
      ),
    );
  }
}
