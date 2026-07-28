import 'dart:async';

import 'package:flutter/material.dart';
import 'package:note_alarm_app/features/todo/data/task_repository.dart';
import 'package:note_alarm_app/features/todo/models/task_model.dart';
import 'package:uuid/uuid.dart';

class TasksProvider extends ChangeNotifier {
  TasksProvider({
    List<Task>? initialTasks,
    TaskRepository? repository,
  }) : _repository = repository {
    if (initialTasks != null) {
      _tasks.addAll(initialTasks);
    } else if (repository == null) {
      _tasks.addAll(_seedTasks);
    }
  }

  static const _uuid = Uuid();

  final TaskRepository? _repository;
  final List<Task> _tasks = [];
  TaskListTab _tab = TaskListTab.all;
  String _searchQuery = '';
  String? _errorMessage;

  TaskListTab get tab => _tab;
  String get searchQuery => _searchQuery;
  String? get errorMessage => _errorMessage;

  Future<void> load() async {
    final repo = _repository;
    if (repo == null) return;
    final result = await repo.getAll();
    result.when(
      success: (items) {
        _tasks
          ..clear()
          ..addAll(items);
        notifyListeners();
      },
      failure: (failure) {
        _errorMessage = failure.message;
        notifyListeners();
      },
    );
  }

  List<Task> get searchableTasks =>
      _tasks.where((t) => !t.isArchived).toList();

  List<Task> get tasks {
    var result = _tasks.where((t) => !t.isArchived).toList();

    switch (_tab) {
      case TaskListTab.all:
        break;
      case TaskListTab.active:
        result = result.where((t) => !t.isCompleted).toList();
      case TaskListTab.completed:
        result = result.where((t) => t.isCompleted).toList();
    }

    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      result = result.where((t) {
        return t.title.toLowerCase().contains(q) ||
            t.category.toLowerCase().contains(q);
      }).toList();
    }

    result.sort((a, b) {
      if (a.isCompleted != b.isCompleted) {
        return a.isCompleted ? 1 : -1;
      }
      final aDue = a.dueDate ?? DateTime(2100);
      final bDue = b.dueDate ?? DateTime(2100);
      return aDue.compareTo(bDue);
    });

    return result;
  }

  List<Task> get archivedTasks =>
      _tasks.where((t) => t.isArchived).toList();

  List<Task> get todayTasks {
    return _tasks
        .where((t) => !t.isArchived && (t.isDueToday || t.isOverdue))
        .toList()
      ..sort((a, b) {
        if (a.isCompleted != b.isCompleted) {
          return a.isCompleted ? 1 : -1;
        }
        return (a.dueDate ?? DateTime(2100))
            .compareTo(b.dueDate ?? DateTime(2100));
      });
  }

  int get totalCount => _tasks.where((t) => !t.isArchived).length;
  int get activeCount =>
      _tasks.where((t) => !t.isArchived && !t.isCompleted).length;
  int get completedCount =>
      _tasks.where((t) => !t.isArchived && t.isCompleted).length;

  double get overallProgress {
    if (totalCount == 0) return 0;
    return completedCount / totalCount;
  }

  Task? getById(String id) {
    try {
      return _tasks.firstWhere((t) => t.id == id);
    } catch (_) {
      return null;
    }
  }

  void setTab(TaskListTab tab) {
    _tab = tab;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  Task addTask(Task task) {
    _tasks.insert(0, task);
    notifyListeners();
    unawaited(_persist(task));
    return task;
  }

  Task createTask({
    required String title,
    required TaskPriority priority,
    required String category,
    DateTime? dueDate,
    double progress = 0,
    TaskRepeat repeat = TaskRepeat.none,
  }) {
    final now = DateTime.now();
    return addTask(
      Task(
        id: _uuid.v4(),
        title: title,
        priority: priority,
        category: category,
        dueDate: dueDate,
        progress: progress,
        repeat: repeat,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  void updateTask(Task task) {
    final index = _tasks.indexWhere((t) => t.id == task.id);
    if (index == -1) return;
    final updated = task.copyWith(updatedAt: DateTime.now());
    _tasks[index] = updated;
    notifyListeners();
    unawaited(_persist(updated));
  }

  void toggleComplete(String id) {
    final task = getById(id);
    if (task == null) return;
    updateTask(
      task.copyWith(
        isCompleted: !task.isCompleted,
        progress: !task.isCompleted ? 1 : task.progress.clamp(0, 0.99),
      ),
    );
  }

  void setProgress(String id, double progress) {
    final task = getById(id);
    if (task == null) return;
    final clamped = progress.clamp(0.0, 1.0);
    updateTask(
      task.copyWith(
        progress: clamped,
        isCompleted: clamped >= 1,
      ),
    );
  }

  void archiveTask(String id) {
    final task = getById(id);
    if (task == null) return;
    updateTask(task.copyWith(isArchived: true));
  }

  void restoreTask(String id) {
    final task = getById(id);
    if (task == null) return;
    updateTask(task.copyWith(isArchived: false));
  }

  void deleteTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
    unawaited(_deletePersisted(id));
  }

  Future<void> _persist(Task task) async {
    final repo = _repository;
    if (repo == null) return;
    final result = await repo.upsert(task);
    result.when(
      success: (_) {},
      failure: (failure) {
        _errorMessage = failure.message;
        notifyListeners();
      },
    );
  }

  Future<void> _deletePersisted(String id) async {
    final repo = _repository;
    if (repo == null) return;
    final result = await repo.delete(id);
    result.when(
      success: (_) {},
      failure: (failure) {
        _errorMessage = failure.message;
        notifyListeners();
      },
    );
  }

  static DateTime _at(int dayOffset, int hour, int minute) {
    final now = DateTime.now();
    final base = DateTime(now.year, now.month, now.day);
    final day = base.add(Duration(days: dayOffset));
    return DateTime(day.year, day.month, day.day, hour, minute);
  }

  static final List<Task> _seedTasks = [
    Task(
      id: 'task-1',
      title: 'Design dashboard UI',
      priority: TaskPriority.high,
      category: 'Work',
      dueDate: _at(0, 11, 0),
      progress: 0.75,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      updatedAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    Task(
      id: 'task-2',
      title: 'Review pull requests',
      priority: TaskPriority.medium,
      category: 'Work',
      dueDate: _at(0, 14, 0),
      progress: 0.3,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      updatedAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    Task(
      id: 'task-3',
      title: 'Update documentation',
      priority: TaskPriority.low,
      category: 'Work',
      dueDate: _at(0, 17, 0),
      isCompleted: true,
      progress: 1,
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
      updatedAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
    Task(
      id: 'task-4',
      title: 'Grocery shopping',
      priority: TaskPriority.medium,
      category: 'Shopping',
      dueDate: _at(1, 10, 0),
      progress: 0,
      createdAt: DateTime.now().subtract(const Duration(hours: 6)),
      updatedAt: DateTime.now().subtract(const Duration(hours: 6)),
    ),
    Task(
      id: 'task-5',
      title: 'Morning workout',
      priority: TaskPriority.high,
      category: 'Health',
      dueDate: _at(-1, 7, 0),
      progress: 0.5,
      createdAt: DateTime.now().subtract(const Duration(days: 4)),
      updatedAt: DateTime.now().subtract(const Duration(days: 4)),
    ),
    Task(
      id: 'task-6',
      title: 'Read Flutter docs',
      priority: TaskPriority.low,
      category: 'Learning',
      dueDate: _at(3, 20, 0),
      progress: 0.2,
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
      updatedAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
    Task(
      id: 'task-7',
      title: 'Plan weekend trip',
      priority: TaskPriority.medium,
      category: 'Personal',
      dueDate: _at(5, 18, 0),
      progress: 0.1,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      updatedAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    Task(
      id: 'task-8',
      title: 'Organize desk',
      priority: TaskPriority.low,
      category: 'Personal',
      progress: 0,
      createdAt: DateTime.now().subtract(const Duration(hours: 12)),
      updatedAt: DateTime.now().subtract(const Duration(hours: 12)),
    ),
  ];
}
