import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/utils/debounce.dart';
import 'package:note_alarm_app/core/widgets/constrained_content.dart';
import 'package:note_alarm_app/core/widgets/modern_app_bar.dart';
import 'package:note_alarm_app/core/widgets/search_field.dart';
import 'package:note_alarm_app/features/alarm/providers/alarms_provider.dart';
import 'package:note_alarm_app/features/calendar/providers/calendar_provider.dart';
import 'package:note_alarm_app/features/expense/providers/expenses_provider.dart';
import 'package:note_alarm_app/features/habit/providers/habits_provider.dart';
import 'package:note_alarm_app/features/journal/providers/journals_provider.dart';
import 'package:note_alarm_app/features/medicine/providers/medicines_provider.dart';
import 'package:note_alarm_app/features/notes/providers/notes_provider.dart';
import 'package:note_alarm_app/features/reminder/providers/reminders_provider.dart';
import 'package:note_alarm_app/features/search/models/global_search_models.dart';
import 'package:note_alarm_app/features/todo/providers/tasks_provider.dart';
import 'package:provider/provider.dart';

class GlobalSearchScreen extends StatefulWidget {
  const GlobalSearchScreen({super.key});

  @override
  State<GlobalSearchScreen> createState() => _GlobalSearchScreenState();
}

class _GlobalSearchScreenState extends State<GlobalSearchScreen> {
  final _controller = TextEditingController();
  final _debounce = Debounce();
  String _query = '';

  @override
  void dispose() {
    _debounce.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _onQueryChanged(String value) {
    _debounce(() {
      if (!mounted) return;
      setState(() => _query = value);
    });
  }

  @override
  Widget build(BuildContext context) {
    final notes = context.watch<NotesProvider>().searchableNotes;
    final reminders = context.watch<RemindersProvider>().searchableReminders;
    final tasks = context.watch<TasksProvider>().searchableTasks;
    final habits = context.watch<HabitsProvider>().habits;
    final journals = context.watch<JournalsProvider>().searchableEntries;
    final expenses = context.watch<ExpensesProvider>().searchableTransactions;
    final medicines = context.watch<MedicinesProvider>().medicines;
    final alarms = context.watch<AlarmsProvider>().allAlarms;
    final events = context.watch<CalendarProvider>().allEvents;

    final hits = GlobalSearchIndex.search(
      query: _query,
      notes: notes,
      reminders: reminders,
      tasks: tasks,
      habits: habits,
      journals: journals,
      transactions: expenses,
      medicines: medicines,
      alarms: alarms,
      events: events,
    );

    final grouped = <GlobalSearchModule, List<GlobalSearchHit>>{};
    for (final hit in hits) {
      grouped.putIfAbsent(hit.module, () => []).add(hit);
    }

    return Scaffold(
      appBar: ModernAppBar(
        title: 'Search',
        showGradient: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: ConstrainedContent(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.lg,
                AppSpacing.sm,
              ),
              child: SearchField(
                controller: _controller,
                hint: 'Search notes, reminders, tasks...',
                autofocus: true,
                onChanged: _onQueryChanged,
              ),
            ),
            Expanded(
              child: _query.trim().isEmpty
                  ? Center(
                      child: Text(
                        'Search across notes, reminders, tasks, and more',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurfaceVariant,
                            ),
                      ),
                    )
                  : hits.isEmpty
                      ? Center(
                          child: Text(
                            'No results for “$_query”',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(
                            AppSpacing.lg,
                            AppSpacing.sm,
                            AppSpacing.lg,
                            AppSpacing.xxl,
                          ),
                          itemCount: grouped.length,
                          itemBuilder: (context, index) {
                            final module = grouped.keys.elementAt(index);
                            final items = grouped[module]!;
                            return _SearchSection(
                              title: GlobalSearchIndex.moduleLabel(module),
                              hits: items,
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchSection extends StatelessWidget {
  const _SearchSection({required this.title, required this.hits});

  final String title;
  final List<GlobalSearchHit> hits;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(
            top: AppSpacing.md,
            bottom: AppSpacing.sm,
          ),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
        ),
        ...hits.map(
          (hit) => Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Material(
              color: Theme.of(context).cardTheme.color,
              borderRadius: BorderRadius.circular(AppColors.radius),
              child: ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppColors.radius),
                  side: BorderSide(
                    color: Theme.of(context)
                        .colorScheme
                        .outline
                        .withValues(alpha: 0.12),
                  ),
                ),
                leading: Icon(hit.icon, color: AppColors.primary),
                title: Text(
                  hit.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: Text(
                  hit.subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () => context.push(hit.route),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
