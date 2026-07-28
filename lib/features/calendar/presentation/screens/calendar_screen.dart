import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/widgets/animated_fab.dart';
import 'package:note_alarm_app/core/widgets/app_bottom_sheet.dart';
import 'package:note_alarm_app/core/widgets/app_snack_bar.dart';
import 'package:note_alarm_app/core/widgets/custom_text_field.dart';
import 'package:note_alarm_app/features/calendar/models/calendar_event_model.dart';
import 'package:note_alarm_app/features/calendar/presentation/widgets/calendar_widgets.dart';
import 'package:note_alarm_app/features/calendar/providers/calendar_provider.dart';
import 'package:note_alarm_app/features/shell/presentation/widgets/shell_tab_scaffold.dart';
import 'package:note_alarm_app/routes/route_names.dart';
import 'package:provider/provider.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  Future<void> _showCreateEventSheet(BuildContext context) async {
    final provider = context.read<CalendarProvider>();
    final titleController = TextEditingController();
    final descriptionController = TextEditingController();
    var time = TimeOfDay.now();

    final created = await AppBottomSheet.show<bool>(
      context: context,
      title: 'New Event',
      isScrollControlled: true,
      child: StatefulBuilder(
        builder: (context, setModalState) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              0,
              AppSpacing.lg,
              AppSpacing.xl,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CustomTextField(
                  controller: titleController,
                  label: 'Title',
                  hint: 'Event title',
                ),
                const SizedBox(height: AppSpacing.md),
                CustomTextField(
                  controller: descriptionController,
                  label: 'Description',
                  hint: 'Optional',
                  maxLines: 3,
                ),
                const SizedBox(height: AppSpacing.md),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Time'),
                  subtitle: Text(time.format(context)),
                  trailing: const Icon(Icons.schedule_rounded),
                  onTap: () async {
                    final picked = await showTimePicker(
                      context: context,
                      initialTime: time,
                    );
                    if (picked != null) {
                      setModalState(() => time = picked);
                    }
                  },
                ),
                const SizedBox(height: AppSpacing.lg),
                FilledButton(
                  onPressed: () {
                    final title = titleController.text.trim();
                    if (title.isEmpty) return;
                    provider.createEvent(
                      title: title,
                      date: provider.selectedDate,
                      time: time,
                      type: CalendarEventType.event,
                      description: descriptionController.text.trim().isEmpty
                          ? null
                          : descriptionController.text.trim(),
                    );
                    Navigator.of(context).pop(true);
                  },
                  child: const Text('Save Event'),
                ),
              ],
            ),
          );
        },
      ),
    );

    titleController.dispose();
    descriptionController.dispose();

    if (created == true && context.mounted) {
      AppSnackBar.show(context, 'Event created', isSuccess: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CalendarProvider>(
      builder: (context, provider, _) {
        return Stack(
          children: [
            ShellTabScaffold(
              title: 'Calendar',
              body: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CalendarMonthView(
                    focusedDay: provider.focusedDay,
                    selectedDay: provider.selectedDate,
                    onDaySelected: provider.onDaySelected,
                    onPageChanged: provider.setFocusedDay,
                    eventLoader: provider.eventsForDay,
                  )
                      .animate()
                      .fadeIn(duration: 300.ms)
                      .slideY(begin: 0.05, end: 0),
                  const SizedBox(height: AppSpacing.sm),
                  MonthHeader(
                    selectedDate: provider.selectedDate,
                    eventCount: provider.selectedDayEventCount,
                    onTodayTap: provider.goToToday,
                  ),
                  Expanded(
                    child: DayAgendaList(
                      events: provider.selectedDayEvents,
                      onEventTap: (event) =>
                          EventDetailSheet.show(context, event),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              right: AppSpacing.lg,
              bottom: AppSpacing.lg,
              child: ExpandableFab(
                actions: [
                  ExpandableFabAction(
                    icon: Icons.event_rounded,
                    label: 'Event',
                    onPressed: () => _showCreateEventSheet(context),
                  ),
                  ExpandableFabAction(
                    icon: Icons.notifications_active_rounded,
                    label: 'Reminder',
                    onPressed: () => context.push(RouteNames.reminderCreate),
                  ),
                  ExpandableFabAction(
                    icon: Icons.check_circle_outline_rounded,
                    label: 'Task',
                    onPressed: () => context.push(RouteNames.todoCreate),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
