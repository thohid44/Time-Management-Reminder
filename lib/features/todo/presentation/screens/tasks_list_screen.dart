import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';
import 'package:note_alarm_app/core/widgets/animated_fab.dart';
import 'package:note_alarm_app/core/widgets/empty_widget.dart';
import 'package:note_alarm_app/core/widgets/modern_app_bar.dart';
import 'package:note_alarm_app/core/widgets/search_field.dart';
import 'package:note_alarm_app/features/todo/models/task_model.dart';
import 'package:note_alarm_app/features/todo/presentation/widgets/todo_widgets.dart';
import 'package:note_alarm_app/features/todo/providers/tasks_provider.dart';
import 'package:note_alarm_app/routes/route_names.dart';
import 'package:provider/provider.dart';

class TasksListScreen extends StatefulWidget {
  const TasksListScreen({super.key});

  @override
  State<TasksListScreen> createState() => _TasksListScreenState();
}

class _TasksListScreenState extends State<TasksListScreen>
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
    context.read<TasksProvider>().setTab(TaskListTab.values[_tabController.index]);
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
      context.read<TasksProvider>().setSearchQuery(value);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TasksProvider>(
      builder: (context, provider, _) {
        final tasks = provider.tasks;

        return Scaffold(
          appBar: ModernAppBar(
            title: 'Todo',
            showGradient: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () =>
                  context.canPop() ? context.pop() : context.go(RouteNames.home),
            ),
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.lg,
                  AppSpacing.lg,
                  AppSpacing.sm,
                ),
                child: ProgressCard(
                  completedCount: provider.completedCount,
                  totalCount: provider.totalCount,
                  activeCount: provider.activeCount,
                  progress: provider.overallProgress,
                )
                    .animate()
                    .fadeIn(duration: 300.ms)
                    .slideY(begin: 0.05, end: 0),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  0,
                  AppSpacing.lg,
                  AppSpacing.sm,
                ),
                child: SearchField(
                  controller: _searchController,
                  hint: 'Search tasks...',
                  onChanged: _onSearchChanged,
                ),
              ),
              TabBar(
                controller: _tabController,
                labelColor: AppColors.primary,
                unselectedLabelColor:
                    Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
                indicatorColor: AppColors.primary,
                tabs: [
                  Tab(text: 'All (${provider.totalCount})'),
                  Tab(text: 'Active (${provider.activeCount})'),
                  Tab(text: 'Done (${provider.completedCount})'),
                ],
              ),
              Expanded(
                child: tasks.isEmpty
                    ? EmptyWidget(
                        icon: Icons.checklist_rounded,
                        title: _emptyTitle(provider.tab),
                        subtitle: _emptySubtitle(provider.tab),
                        actionLabel: 'Add Task',
                        onAction: () => context.push(RouteNames.todoCreate),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        itemCount: tasks.length,
                        itemBuilder: (context, index) {
                          final task = tasks[index];
                          return Padding(
                            padding:
                                const EdgeInsets.only(bottom: AppSpacing.md),
                            child: TaskTile(
                              task: task,
                              onTap: () => context.push(
                                '${RouteNames.todo}/${task.id}/edit',
                              ),
                              onToggle: () =>
                                  provider.toggleComplete(task.id),
                              onDelete: () => provider.deleteTask(task.id),
                            )
                                .animate()
                                .fadeIn(
                                  delay: Duration(milliseconds: 40 * index),
                                )
                                .slideX(begin: 0.03),
                          );
                        },
                      ),
              ),
            ],
          ),
          floatingActionButton: AnimatedFab(
            onPressed: () => context.push(RouteNames.todoCreate),
            tooltip: 'Add Task',
          ),
        );
      },
    );
  }

  String _emptyTitle(TaskListTab tab) {
    switch (tab) {
      case TaskListTab.all:
        return 'No tasks yet';
      case TaskListTab.active:
        return 'All caught up!';
      case TaskListTab.completed:
        return 'No completed tasks';
    }
  }

  String _emptySubtitle(TaskListTab tab) {
    switch (tab) {
      case TaskListTab.all:
        return 'Create your first task to stay organized';
      case TaskListTab.active:
        return 'You have no active tasks right now';
      case TaskListTab.completed:
        return 'Complete tasks to see them here';
    }
  }
}
