import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/widgets/animated_fab.dart';
import 'package:note_alarm_app/core/widgets/empty_widget.dart';
import 'package:note_alarm_app/core/widgets/search_field.dart';
import 'package:note_alarm_app/features/reminder/models/reminder_model.dart';
import 'package:note_alarm_app/features/reminder/presentation/widgets/reminder_widgets.dart';
import 'package:note_alarm_app/features/reminder/providers/reminders_provider.dart';
import 'package:note_alarm_app/features/shell/presentation/widgets/shell_tab_scaffold.dart';
import 'package:note_alarm_app/routes/route_names.dart';
import 'package:provider/provider.dart';

class RemindersListScreen extends StatefulWidget {
  const RemindersListScreen({super.key});

  @override
  State<RemindersListScreen> createState() => _RemindersListScreenState();
}

class _RemindersListScreenState extends State<RemindersListScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(_onTabChanged);
  }

  void _onTabChanged() {
    if (_tabController.indexIsChanging) return;
    final tab = ReminderListTab.values[_tabController.index];
    context.read<RemindersProvider>().setTab(tab);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      context.read<RemindersProvider>().setSearchQuery(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<RemindersProvider>(
      builder: (context, provider, _) {
        final reminders = provider.reminders;

        return Stack(
          children: [
            ShellTabScaffold(
              title: 'Reminders',
              body: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.lg,
                      0,
                      AppSpacing.lg,
                      AppSpacing.sm,
                    ),
                    child: SearchField(
                      controller: _searchController,
                      hint: 'Search reminders...',
                      onChanged: _onSearchChanged,
                    ),
                  ),
                  TabBar(
                    controller: _tabController,
                    labelColor: AppColors.primary,
                    unselectedLabelColor: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: 0.5),
                    indicatorColor: AppColors.primary,
                    tabs: [
                      Tab(text: 'Today (${provider.todayCount})'),
                      Tab(text: 'Upcoming (${provider.upcomingCount})'),
                      Tab(text: 'Done (${provider.completedCount})'),
                    ],
                  ),
                  Expanded(
                    child: reminders.isEmpty
                        ? EmptyWidget(
                            icon: Icons.notifications_none_rounded,
                            title: _emptyTitle(provider.tab),
                            subtitle: 'Create a reminder to stay on track',
                            actionLabel: 'Add Reminder',
                            onAction: () =>
                                context.push(RouteNames.reminderCreate),
                          )
                        : ListView.separated(
                            padding: const EdgeInsets.all(AppSpacing.lg),
                            itemCount: reminders.length,
                            separatorBuilder: (context, index) =>
                                const SizedBox(height: AppSpacing.md),
                            itemBuilder: (context, index) {
                              final reminder = reminders[index];
                              return ReminderCard(
                                reminder: reminder,
                                onTap: () => context.push(
                                  '${RouteNames.reminder}/${reminder.id}',
                                ),
                                onToggleComplete: () =>
                                    provider.toggleComplete(reminder.id),
                                onDelete: () =>
                                    provider.deleteReminder(reminder.id),
                              )
                                  .animate()
                                  .fadeIn(
                                    delay: Duration(milliseconds: 40 * index),
                                  )
                                  .slideX(begin: 0.03);
                            },
                          ),
                  ),
                ],
              ),
            ),
            Positioned(
              right: AppSpacing.lg,
              bottom: AppSpacing.lg,
              child: AnimatedFab(
                tooltip: 'Add Reminder',
                icon: Icons.add_alert_rounded,
                onPressed: () => context.push(RouteNames.reminderCreate),
              ),
            ),
          ],
        );
      },
    );
  }

  String _emptyTitle(ReminderListTab tab) {
    return switch (tab) {
      ReminderListTab.today => 'No reminders for today',
      ReminderListTab.upcoming => 'No upcoming reminders',
      ReminderListTab.completed => 'No completed reminders',
    };
  }
}
