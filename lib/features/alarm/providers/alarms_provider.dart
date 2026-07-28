import 'dart:async';

import 'package:flutter/material.dart';
import 'package:note_alarm_app/core/services/notification_service.dart';
import 'package:note_alarm_app/features/alarm/data/alarm_repository.dart';
import 'package:note_alarm_app/features/alarm/data/alarm_scheduler.dart';
import 'package:note_alarm_app/features/alarm/models/alarm_model.dart';
import 'package:note_alarm_app/features/settings/data/settings_repository.dart';
import 'package:uuid/uuid.dart';

class AlarmsProvider extends ChangeNotifier {
  AlarmsProvider({
    List<Alarm>? initialAlarms,
    AlarmRepository? repository,
    NotificationService? notificationService,
    SettingsRepository? settingsRepository,
  })  : _repository = repository,
        _notificationService = notificationService,
        _settingsRepository = settingsRepository {
    if (initialAlarms != null) {
      _alarms.addAll(initialAlarms);
      if (notificationService != null) {
        unawaited(_rescheduleAll());
      }
    } else if (repository == null) {
      _alarms.addAll(_seedAlarms);
    }
  }

  static const _uuid = Uuid();

  final AlarmRepository? _repository;
  final NotificationService? _notificationService;
  final SettingsRepository? _settingsRepository;

  final List<Alarm> _alarms = [];
  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  List<Alarm> get alarms {
    final sorted = List<Alarm>.from(_alarms);
    sorted.sort((a, b) {
      final aMin = a.time.hour * 60 + a.time.minute;
      final bMin = b.time.hour * 60 + b.time.minute;
      return aMin.compareTo(bMin);
    });
    return sorted;
  }

  List<Alarm> get nextUpAlarms {
    final upcoming = _alarms.where((a) => a.isEnabled && a.isNextToday).toList();
    upcoming.sort((a, b) {
      final aNext = a.nextFireDateTime();
      final bNext = b.nextFireDateTime();
      if (aNext == null && bNext == null) return 0;
      if (aNext == null) return 1;
      if (bNext == null) return -1;
      return aNext.compareTo(bNext);
    });
    return upcoming;
  }

  List<Alarm> get allAlarms => alarms;

  int get enabledCount => _alarms.where((a) => a.isEnabled).length;

  Alarm? getById(String id) {
    try {
      return _alarms.firstWhere((a) => a.id == id);
    } catch (_) {
      return null;
    }
  }

  Alarm? get nextEnabledAlarm {
    DateTime? soonest;
    Alarm? result;
    for (final alarm in _alarms.where((a) => a.isEnabled)) {
      final next = alarm.nextFireDateTime();
      if (next == null) continue;
      if (soonest == null || next.isBefore(soonest)) {
        soonest = next;
        result = alarm;
      }
    }
    return result;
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
        _alarms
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

  void toggleEnabled(String id) {
    final index = _alarms.indexWhere((a) => a.id == id);
    if (index == -1) return;
    final updated = _alarms[index].copyWith(
      isEnabled: !_alarms[index].isEnabled,
      updatedAt: DateTime.now(),
      clearSnoozeUntil: true,
    );
    _alarms[index] = updated;
    notifyListeners();
    unawaited(_persistAndSchedule(updated));
  }

  Alarm createAlarm({
    required TimeOfDay time,
    required String label,
    required List<int> repeatDays,
    String tone = 'Default',
    bool vibrationEnabled = true,
    int snoozeMinutes = 10,
    bool mathChallengeEnabled = false,
    bool customRepeat = false,
    String? linkedNoteId,
  }) {
    final now = DateTime.now();
    final alarm = Alarm(
      id: _uuid.v4(),
      time: time,
      label: label,
      repeatDays: repeatDays,
      tone: tone,
      vibrationEnabled: vibrationEnabled,
      snoozeMinutes: snoozeMinutes,
      mathChallengeEnabled: mathChallengeEnabled,
      customRepeat: customRepeat,
      linkedNoteId: linkedNoteId,
      createdAt: now,
      updatedAt: now,
    );
    _alarms.add(alarm);
    notifyListeners();
    unawaited(_persistAndSchedule(alarm));
    return alarm;
  }

  void updateAlarm(Alarm alarm) {
    final index = _alarms.indexWhere((a) => a.id == alarm.id);
    if (index == -1) return;
    final updated = alarm.copyWith(updatedAt: DateTime.now());
    _alarms[index] = updated;
    notifyListeners();
    unawaited(_persistAndSchedule(updated));
  }

  void deleteAlarm(String id) {
    _alarms.removeWhere((a) => a.id == id);
    notifyListeners();
    unawaited(_deletePersisted(id));
  }

  /// Snooze the alarm by its configured snooze minutes.
  void snoozeAlarm(String id) {
    final index = _alarms.indexWhere((a) => a.id == id);
    if (index == -1) return;
    final alarm = _alarms[index];
    final until = AlarmScheduler.snoozeUntil(alarm);
    final updated = alarm.copyWith(
      snoozeUntil: until,
      updatedAt: DateTime.now(),
    );
    _alarms[index] = updated;
    notifyListeners();
    unawaited(_persistAndSchedule(updated));
  }

  /// Dismiss / stop ringing: clear snooze and cancel pending notifications,
  /// then reschedule the next regular occurrence if still enabled.
  void dismissAlarm(String id) {
    final index = _alarms.indexWhere((a) => a.id == id);
    if (index == -1) return;
    final updated = _alarms[index].copyWith(
      clearSnoozeUntil: true,
      updatedAt: DateTime.now(),
    );
    _alarms[index] = updated;
    notifyListeners();
    unawaited(_persistAndSchedule(updated));
  }

  void stopAlarm(String id) => dismissAlarm(id);

  Future<void> _persistAndSchedule(Alarm alarm) async {
    final repo = _repository;
    if (repo != null) {
      final result = await repo.upsert(alarm);
      result.when(
        success: (_) {},
        failure: (failure) {
          _errorMessage = failure.message;
          notifyListeners();
          debugPrint('Alarm persist failed: ${failure.message}');
        },
      );
    }
    await _syncNotification(alarm);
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
    await _notificationService?.cancelAlarm(id);
  }

  Future<void> _syncNotification(Alarm alarm) async {
    final notifications = _notificationService;
    if (notifications == null || !notifications.isInitialized) return;

    final settingsRepo = _settingsRepository;
    if (settingsRepo != null) {
      final settings = await settingsRepo.load();
      final enabled = settings.valueOrNull?.alarmsEnabled ?? true;
      if (!enabled) {
        await notifications.cancelAlarm(alarm.id);
        return;
      }
    }

    await notifications.scheduleAlarm(alarm);
  }

  Future<void> _rescheduleAll() async {
    final notifications = _notificationService;
    if (notifications == null || !notifications.isInitialized) return;
    for (final alarm in _alarms) {
      await _syncNotification(alarm);
    }
  }

  Future<void> resyncNotifications() => _rescheduleAll();

  static List<Alarm> get _seedAlarms => [
        Alarm(
          id: 'alarm-1',
          time: const TimeOfDay(hour: 6, minute: 0),
          label: 'Wake up & workout',
          repeatDays: const [
            DateTime.monday,
            DateTime.tuesday,
            DateTime.wednesday,
            DateTime.thursday,
            DateTime.friday,
          ],
          createdAt: DateTime.now().subtract(const Duration(days: 10)),
          updatedAt: DateTime.now().subtract(const Duration(days: 10)),
          linkedNoteId: 'note-7',
        ),
        Alarm(
          id: 'alarm-2',
          time: const TimeOfDay(hour: 7, minute: 30),
          label: 'Morning routine',
          repeatDays: AlarmWeekday.all,
          createdAt: DateTime.now().subtract(const Duration(days: 8)),
          updatedAt: DateTime.now().subtract(const Duration(days: 8)),
        ),
        Alarm(
          id: 'alarm-3',
          time: const TimeOfDay(hour: 12, minute: 0),
          label: 'Lunch break',
          repeatDays: const [
            DateTime.monday,
            DateTime.wednesday,
            DateTime.friday,
          ],
          createdAt: DateTime.now().subtract(const Duration(days: 5)),
          updatedAt: DateTime.now().subtract(const Duration(days: 5)),
          isEnabled: false,
          linkedNoteId: 'note-3',
        ),
        Alarm(
          id: 'alarm-4',
          time: const TimeOfDay(hour: 22, minute: 0),
          label: 'Wind down',
          repeatDays: AlarmWeekday.all,
          createdAt: DateTime.now().subtract(const Duration(days: 14)),
          updatedAt: DateTime.now().subtract(const Duration(days: 14)),
          snoozeMinutes: 5,
          mathChallengeEnabled: true,
        ),
        Alarm(
          id: 'alarm-5',
          time: const TimeOfDay(hour: 8, minute: 45),
          label: 'Team standup prep',
          repeatDays: const [
            DateTime.monday,
            DateTime.tuesday,
            DateTime.thursday,
          ],
          createdAt: DateTime.now().subtract(const Duration(days: 3)),
          updatedAt: DateTime.now().subtract(const Duration(days: 3)),
          linkedNoteId: 'note-1',
          customRepeat: true,
        ),
      ];
}
