import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/widgets/animated_fab.dart';
import 'package:note_alarm_app/core/widgets/empty_widget.dart';
import 'package:note_alarm_app/core/widgets/modern_app_bar.dart';
import 'package:note_alarm_app/core/widgets/section_title.dart';
import 'package:note_alarm_app/features/alarm/presentation/widgets/alarm_widgets.dart';
import 'package:note_alarm_app/features/alarm/providers/alarms_provider.dart';
import 'package:note_alarm_app/features/notes/providers/notes_provider.dart';
import 'package:note_alarm_app/routes/route_names.dart';
import 'package:provider/provider.dart';

class AlarmsListScreen extends StatelessWidget {
  const AlarmsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<AlarmsProvider, NotesProvider>(
      builder: (context, alarmsProvider, notesProvider, _) {
        final nextUp = alarmsProvider.nextUpAlarms;
        final allAlarms = alarmsProvider.allAlarms;

        return Scaffold(
          appBar: ModernAppBar(
            title: 'Alarms',
            showGradient: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () => context.canPop() ? context.pop() : context.go(RouteNames.home),
            ),
          ),
          body: allAlarms.isEmpty
              ? EmptyWidget(
                  icon: Icons.alarm_rounded,
                  title: 'No alarms yet',
                  subtitle: 'Set an alarm to never miss important moments',
                  actionLabel: 'Add Alarm',
                  onAction: () => context.push(RouteNames.alarmCreate),
                )
              : ListView(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  children: [
                    if (nextUp.isNotEmpty) ...[
                      SectionTitle(
                        title: 'Next Up',
                        action: Text(
                          '${nextUp.length} today',
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      ...nextUp.asMap().entries.map((entry) {
                        final alarm = entry.value;
                        return Padding(
                          padding:
                              const EdgeInsets.only(bottom: AppSpacing.md),
                          child: AlarmTile(
                            alarm: alarm,
                            linkedNoteTitle: _noteTitle(
                              notesProvider,
                              alarm.linkedNoteId,
                            ),
                            onTap: () => context.push(
                              '${RouteNames.alarm}/${alarm.id}/edit',
                            ),
                            onToggle: () =>
                                alarmsProvider.toggleEnabled(alarm.id),
                            onDelete: () =>
                                alarmsProvider.deleteAlarm(alarm.id),
                          )
                              .animate()
                              .fadeIn(
                                delay: Duration(milliseconds: 50 * entry.key),
                              )
                              .slideX(begin: 0.03),
                        );
                      }),
                      const SizedBox(height: AppSpacing.lg),
                    ],
                    SectionTitle(
                      title: 'All Alarms',
                      action: Text(
                        '${alarmsProvider.enabledCount} active',
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    ...allAlarms.asMap().entries.map((entry) {
                      final alarm = entry.value;
                      if (nextUp.any((a) => a.id == alarm.id)) {
                        return const SizedBox.shrink();
                      }
                      return Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.md),
                        child: AlarmTile(
                          alarm: alarm,
                          linkedNoteTitle: _noteTitle(
                            notesProvider,
                            alarm.linkedNoteId,
                          ),
                          onTap: () => context.push(
                            '${RouteNames.alarm}/${alarm.id}/edit',
                          ),
                          onToggle: () =>
                              alarmsProvider.toggleEnabled(alarm.id),
                          onDelete: () =>
                              alarmsProvider.deleteAlarm(alarm.id),
                        )
                            .animate()
                            .fadeIn(
                              delay: Duration(milliseconds: 40 * entry.key),
                            )
                            .slideX(begin: 0.03),
                      );
                    }),
                    const SizedBox(height: 80),
                  ],
                ),
          floatingActionButton: AnimatedFab(
            tooltip: 'Add Alarm',
            icon: Icons.alarm_add_rounded,
            onPressed: () => context.push(RouteNames.alarmCreate),
          ),
        );
      },
    );
  }

  String? _noteTitle(NotesProvider notes, String? noteId) {
    if (noteId == null) return null;
    return notes.getById(noteId)?.title;
  }
}
