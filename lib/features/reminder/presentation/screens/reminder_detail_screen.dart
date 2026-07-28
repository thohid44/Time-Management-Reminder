import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/utils/date_utils.dart';
import 'package:note_alarm_app/core/widgets/confirmation_dialog.dart';
import 'package:note_alarm_app/core/widgets/glass_card.dart';
import 'package:note_alarm_app/core/widgets/modern_app_bar.dart';
import 'package:note_alarm_app/features/reminder/models/reminder_model.dart';
import 'package:note_alarm_app/features/reminder/presentation/widgets/reminder_widgets.dart';
import 'package:note_alarm_app/features/reminder/providers/reminders_provider.dart';
import 'package:note_alarm_app/routes/route_names.dart';
import 'package:provider/provider.dart';

class ReminderDetailScreen extends StatelessWidget {
  const ReminderDetailScreen({super.key, required this.reminderId});

  final String reminderId;

  @override
  Widget build(BuildContext context) {
    final reminder = context.watch<RemindersProvider>().getById(reminderId);

    if (reminder == null) {
      return Scaffold(
        appBar: ModernAppBar(title: 'Reminder not found'),
        body: const Center(child: Text('This reminder no longer exists.')),
      );
    }

    return Scaffold(
      appBar: ModernAppBar(
        title: 'Reminder Details',
        showGradient: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_rounded),
            onPressed: () => context.push(
              '${RouteNames.reminder}/${reminder.id}/edit',
            ),
          ),
          PopupMenuButton<String>(
            onSelected: (value) async {
              final provider = context.read<RemindersProvider>();
              if (value == 'complete') {
                provider.toggleComplete(reminder.id);
                if (context.mounted) context.pop();
              } else if (value == 'delete') {
                final confirmed = await ConfirmationDialog.show(
                  context: context,
                  title: 'Delete reminder?',
                  message: 'This reminder will be permanently deleted.',
                );
                if (confirmed && context.mounted) {
                  provider.deleteReminder(reminder.id);
                  context.pop();
                }
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'complete',
                child: Text(
                  reminder.isCompleted
                      ? 'Mark incomplete'
                      : 'Mark complete',
                ),
              ),
              const PopupMenuItem(
                value: 'delete',
                child: Text(
                  'Delete',
                  style: TextStyle(color: AppColors.error),
                ),
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          reminder.title,
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                      ),
                      PriorityBadge(priority: reminder.priority),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  if (reminder.description.isNotEmpty)
                    Text(
                      reminder.description,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            height: 1.5,
                          ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            _DetailTile(
              icon: Icons.calendar_today_rounded,
              label: 'Date',
              value: DateFormat.yMMMEd().format(reminder.dateTime),
            ),
            _DetailTile(
              icon: Icons.schedule_rounded,
              label: 'Time',
              value: DateUtilsHelper.formatTime(reminder.time),
            ),
            _DetailTile(
              icon: Icons.repeat_rounded,
              label: 'Repeat',
              value: ReminderConstants.repeatLabel(reminder.repeat),
            ),
            _DetailTile(
              icon: Icons.label_outline_rounded,
              label: 'Category',
              value: reminder.category,
            ),
            _DetailTile(
              icon: Icons.notifications_rounded,
              label: 'Notification',
              value: reminder.notificationEnabled ? 'Enabled' : 'Disabled',
            ),
            if (reminder.location != null)
              _DetailTile(
                icon: Icons.location_on_outlined,
                label: 'Location',
                value: reminder.location!,
              ),
            const SizedBox(height: AppSpacing.lg),
            if (reminder.hasImage || reminder.hasVoice || reminder.hasPdf) ...[
              Text(
                'Attachments',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: AppSpacing.sm),
              ReminderAttachmentPlaceholders(
                hasImage: reminder.hasImage,
                hasVoice: reminder.hasVoice,
                hasPdf: reminder.hasPdf,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _DetailTile extends StatelessWidget {
  const _DetailTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: AppColors.primary),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withValues(alpha: 0.5),
                      ),
                ),
                Text(
                  value,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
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
