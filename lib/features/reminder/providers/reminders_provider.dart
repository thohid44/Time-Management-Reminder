import 'dart:async';

import 'package:flutter/material.dart';
import 'package:note_alarm_app/core/services/notification_service.dart';
import 'package:note_alarm_app/features/reminder/data/reminder_repository.dart';
import 'package:note_alarm_app/features/reminder/models/reminder_model.dart';
import 'package:note_alarm_app/features/settings/data/settings_repository.dart';
import 'package:uuid/uuid.dart';

class RemindersProvider extends ChangeNotifier {
  RemindersProvider({
    List<Reminder>? initialReminders,
    ReminderRepository? repository,
    NotificationService? notificationService,
    SettingsRepository? settingsRepository,
  })  : _repository = repository,
        _notificationService = notificationService,
        _settingsRepository = settingsRepository {
    if (initialReminders != null) {
      _reminders.addAll(initialReminders);
      if (notificationService != null) {
        unawaited(_rescheduleAll());
      }
    } else if (repository == null) {
      _reminders.addAll(_seedReminders);
    }
  }

  static const _uuid = Uuid();

  final ReminderRepository? _repository;
  final NotificationService? _notificationService;
  final SettingsRepository? _settingsRepository;

  final List<Reminder> _reminders = [];
  ReminderListTab _tab = ReminderListTab.today;
  String _searchQuery = '';
  ReminderSort _sort = ReminderSort.dateAsc;
  ReminderFilter _filter = ReminderFilter.empty;
  bool _isLoading = false;
  String? _errorMessage;

  ReminderListTab get tab => _tab;
  String get searchQuery => _searchQuery;
  ReminderSort get sort => _sort;
  ReminderFilter get filter => _filter;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  List<Reminder> get searchableReminders =>
      _reminders.where((r) => !r.isArchived).toList();

  List<Reminder> get reminders {
    var result = _reminders.where((r) => !r.isArchived).toList();

    switch (_tab) {
      case ReminderListTab.today:
        result = result.where((r) => r.isToday && !r.isCompleted).toList();
      case ReminderListTab.upcoming:
        result = result.where((r) => r.isUpcoming).toList();
      case ReminderListTab.completed:
        result = result.where((r) => r.isCompleted).toList();
    }

    result = _applyFilter(result);
    result = _applySearch(result);
    _applySort(result);
    return result;
  }

  List<Reminder> get archivedReminders {
    var result = _reminders.where((r) => r.isArchived).toList();
    result = _applySearch(result);
    _applySort(result);
    return result;
  }

  int get todayCount => _reminders
      .where((r) => !r.isArchived && r.isToday && !r.isCompleted)
      .length;

  int get upcomingCount =>
      _reminders.where((r) => !r.isArchived && r.isUpcoming).length;

  int get completedCount =>
      _reminders.where((r) => !r.isArchived && r.isCompleted).length;

  int get totalCount => _reminders.where((r) => !r.isArchived).length;

  List<Reminder> get todayReminders {
    return _reminders
        .where((r) => !r.isArchived && r.isToday)
        .toList()
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  Reminder? getById(String id) {
    try {
      return _reminders.firstWhere((r) => r.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> load() async {
    final repo = _repository;
    if (repo == null) return;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final result = await repo.getAll();
    result.when(
      success: (items) {
        _reminders
          ..clear()
          ..addAll(items);
        _isLoading = false;
        notifyListeners();
        unawaited(_rescheduleAll());
      },
      failure: (failure) {
        _isLoading = false;
        _errorMessage = failure.message;
        notifyListeners();
      },
    );
  }

  void setTab(ReminderListTab tab) {
    _tab = tab;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setSort(ReminderSort sort) {
    if (_sort == sort) return;
    _sort = sort;
    notifyListeners();
  }

  void setFilter(ReminderFilter filter) {
    _filter = filter;
    notifyListeners();
  }

  void clearFilter() {
    _filter = ReminderFilter.empty;
    notifyListeners();
  }

  Reminder addReminder(Reminder reminder) {
    _reminders.insert(0, reminder);
    notifyListeners();
    unawaited(_persistAndSchedule(reminder));
    return reminder;
  }

  Reminder createReminder({
    required String title,
    required String description,
    required DateTime dateTime,
    required ReminderRepeat repeat,
    required ReminderPriority priority,
    required String category,
    required Color color,
    String? location,
    bool notificationEnabled = true,
    bool hasImage = false,
    bool hasVoice = false,
    bool hasPdf = false,
    String? imagePath,
    String? voicePath,
    String? pdfPath,
  }) {
    final now = DateTime.now();
    return addReminder(
      Reminder(
        id: _uuid.v4(),
        title: title,
        description: description,
        dateTime: dateTime,
        repeat: repeat,
        priority: priority,
        category: category,
        color: color,
        location: location,
        notificationEnabled: notificationEnabled,
        hasImage: hasImage,
        hasVoice: hasVoice,
        hasPdf: hasPdf,
        imagePath: imagePath,
        voicePath: voicePath,
        pdfPath: pdfPath,
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  void updateReminder(Reminder reminder) {
    final index = _reminders.indexWhere((r) => r.id == reminder.id);
    if (index == -1) return;
    final updated = reminder.copyWith(updatedAt: DateTime.now());
    _reminders[index] = updated;
    notifyListeners();
    unawaited(_persistAndSchedule(updated));
  }

  void deleteReminder(String id) {
    _reminders.removeWhere((r) => r.id == id);
    notifyListeners();
    unawaited(_deletePersisted(id));
  }

  void toggleComplete(String id) {
    final index = _reminders.indexWhere((r) => r.id == id);
    if (index == -1) return;
    final r = _reminders[index];
    final updated = r.copyWith(
      isCompleted: !r.isCompleted,
      updatedAt: DateTime.now(),
    );
    _reminders[index] = updated;
    notifyListeners();
    unawaited(_persistAndSchedule(updated));
  }

  void archiveReminder(String id) {
    final index = _reminders.indexWhere((r) => r.id == id);
    if (index == -1) return;
    final updated = _reminders[index].copyWith(
      isArchived: true,
      updatedAt: DateTime.now(),
    );
    _reminders[index] = updated;
    notifyListeners();
    unawaited(_persistAndSchedule(updated));
  }

  void restoreReminder(String id) {
    final index = _reminders.indexWhere((r) => r.id == id);
    if (index == -1) return;
    final updated = _reminders[index].copyWith(
      isArchived: false,
      updatedAt: DateTime.now(),
    );
    _reminders[index] = updated;
    notifyListeners();
    unawaited(_persistAndSchedule(updated));
  }

  List<Reminder> _applyFilter(List<Reminder> input) {
    var result = input;
    final category = _filter.category;
    if (category != null && category.isNotEmpty) {
      result = result.where((r) => r.category == category).toList();
    }
    final priority = _filter.priority;
    if (priority != null) {
      result = result.where((r) => r.priority == priority).toList();
    }
    final status = _filter.status;
    if (status != null) {
      result = switch (status) {
        'completed' => result.where((r) => r.isCompleted).toList(),
        'pending' => result.where((r) => !r.isCompleted).toList(),
        'archived' => result.where((r) => r.isArchived).toList(),
        _ => result,
      };
    }
    return result;
  }

  List<Reminder> _applySearch(List<Reminder> input) {
    if (_searchQuery.isEmpty) return input;
    final q = _searchQuery.toLowerCase();
    return input.where((r) {
      return r.title.toLowerCase().contains(q) ||
          r.description.toLowerCase().contains(q) ||
          r.category.toLowerCase().contains(q);
    }).toList();
  }

  void _applySort(List<Reminder> list) {
    int priorityRank(ReminderPriority p) => switch (p) {
          ReminderPriority.high => 0,
          ReminderPriority.medium => 1,
          ReminderPriority.low => 2,
        };

    switch (_sort) {
      case ReminderSort.dateAsc:
        list.sort((a, b) => a.dateTime.compareTo(b.dateTime));
      case ReminderSort.dateDesc:
        list.sort((a, b) => b.dateTime.compareTo(a.dateTime));
      case ReminderSort.titleAsc:
        list.sort(
          (a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()),
        );
      case ReminderSort.titleDesc:
        list.sort(
          (a, b) => b.title.toLowerCase().compareTo(a.title.toLowerCase()),
        );
      case ReminderSort.priorityDesc:
        list.sort(
          (a, b) => priorityRank(a.priority).compareTo(priorityRank(b.priority)),
        );
      case ReminderSort.recentlyAdded:
        list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      case ReminderSort.recentlyUpdated:
        list.sort((a, b) {
          final aUpdated = a.updatedAt ?? a.createdAt;
          final bUpdated = b.updatedAt ?? b.createdAt;
          return bUpdated.compareTo(aUpdated);
        });
    }
  }

  Future<void> _persistAndSchedule(Reminder reminder) async {
    final repo = _repository;
    if (repo != null) {
      final result = await repo.upsert(reminder);
      result.when(
        success: (_) {},
        failure: (failure) {
          _errorMessage = failure.message;
          notifyListeners();
          debugPrint('Reminder persist failed: ${failure.message}');
        },
      );
    }
    await _syncNotification(reminder);
  }

  Future<void> _deletePersisted(String id) async {
    final repo = _repository;
    if (repo != null) {
      final result = await repo.delete(id);
      result.when(
        success: (_) {},
        failure: (failure) {
          _errorMessage = failure.message;
          notifyListeners();
        },
      );
    }
    await _notificationService?.cancelReminder(id);
  }

  Future<void> _syncNotification(Reminder reminder) async {
    final notifications = _notificationService;
    if (notifications == null || !notifications.isInitialized) return;

    final settingsRepo = _settingsRepository;
    if (settingsRepo != null) {
      final settings = await settingsRepo.load();
      final enabled = settings.valueOrNull?.remindersEnabled ?? true;
      if (!enabled) {
        await notifications.cancelReminder(reminder.id);
        return;
      }
    }

    await notifications.scheduleReminder(reminder);
  }

  Future<void> _rescheduleAll() async {
    final notifications = _notificationService;
    if (notifications == null || !notifications.isInitialized) return;

    for (final reminder in _reminders) {
      await _syncNotification(reminder);
    }
  }

  Future<void> resyncNotifications() => _rescheduleAll();

  static List<Reminder> get _seedReminders {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    return [
      Reminder(
        id: 'rem-1',
        title: 'Team standup meeting',
        description: 'Daily sync with the product team on Zoom.',
        dateTime: today.add(const Duration(hours: 9, minutes: 30)),
        repeat: ReminderRepeat.daily,
        priority: ReminderPriority.high,
        category: 'Work',
        color: ReminderConstants.colors[0],
        createdAt: now.subtract(const Duration(days: 5)),
        updatedAt: now.subtract(const Duration(days: 5)),
        notificationEnabled: true,
      ),
      Reminder(
        id: 'rem-2',
        title: 'Take vitamins',
        description: 'Vitamin D and Omega-3 supplements.',
        dateTime: today.add(const Duration(hours: 12)),
        repeat: ReminderRepeat.daily,
        priority: ReminderPriority.medium,
        category: 'Health',
        color: ReminderConstants.colors[1],
        createdAt: now.subtract(const Duration(days: 10)),
        updatedAt: now.subtract(const Duration(days: 10)),
      ),
      Reminder(
        id: 'rem-3',
        title: 'Submit project report',
        description: 'Finalize Q2 report and send to manager.',
        dateTime: today.add(const Duration(hours: 17)),
        repeat: ReminderRepeat.none,
        priority: ReminderPriority.high,
        category: 'Work',
        color: ReminderConstants.colors[3],
        createdAt: now.subtract(const Duration(days: 2)),
        updatedAt: now.subtract(const Duration(days: 2)),
        hasPdf: true,
      ),
      Reminder(
        id: 'rem-4',
        title: 'Dentist appointment',
        description: 'Annual dental checkup at City Clinic.',
        dateTime: today.add(const Duration(days: 2, hours: 10)),
        repeat: ReminderRepeat.none,
        priority: ReminderPriority.medium,
        category: 'Health',
        color: ReminderConstants.colors[1],
        location: 'City Clinic, Downtown',
        createdAt: now.subtract(const Duration(days: 7)),
        updatedAt: now.subtract(const Duration(days: 7)),
      ),
      Reminder(
        id: 'rem-5',
        title: 'Pay electricity bill',
        description: 'Due before the 15th of the month.',
        dateTime: today.add(const Duration(days: 5, hours: 18)),
        repeat: ReminderRepeat.monthly,
        priority: ReminderPriority.low,
        category: 'Personal',
        color: ReminderConstants.colors[2],
        createdAt: now.subtract(const Duration(days: 3)),
        updatedAt: now.subtract(const Duration(days: 3)),
      ),
      Reminder(
        id: 'rem-6',
        title: 'Grocery shopping',
        description: 'Buy items from the shared grocery list.',
        dateTime: today.add(const Duration(days: 1, hours: 11)),
        repeat: ReminderRepeat.weekly,
        priority: ReminderPriority.low,
        category: 'Shopping',
        color: ReminderConstants.colors[4],
        createdAt: now.subtract(const Duration(days: 1)),
        updatedAt: now.subtract(const Duration(days: 1)),
        hasImage: true,
      ),
      Reminder(
        id: 'rem-7',
        title: 'Call with client',
        description: 'Discuss Phase 5 requirements.',
        dateTime: today.subtract(const Duration(hours: 2)),
        repeat: ReminderRepeat.none,
        priority: ReminderPriority.high,
        category: 'Work',
        color: ReminderConstants.colors[0],
        createdAt: now.subtract(const Duration(days: 1)),
        updatedAt: now.subtract(const Duration(days: 1)),
        isCompleted: true,
        hasVoice: true,
      ),
      Reminder(
        id: 'rem-8',
        title: 'Morning workout',
        description: '30 min cardio + stretching routine.',
        dateTime: today.subtract(const Duration(days: 1, hours: -7)),
        repeat: ReminderRepeat.daily,
        priority: ReminderPriority.medium,
        category: 'Health',
        color: ReminderConstants.colors[1],
        createdAt: now.subtract(const Duration(days: 14)),
        updatedAt: now.subtract(const Duration(days: 14)),
        isCompleted: true,
      ),
    ];
  }
}
