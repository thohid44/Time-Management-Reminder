import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show TimeOfDay;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:note_alarm_app/core/error/app_failure.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:note_alarm_app/features/alarm/models/alarm_model.dart';
import 'package:note_alarm_app/features/medicine/models/medicine_model.dart';
import 'package:note_alarm_app/features/reminder/models/reminder_model.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

typedef NotificationTapCallback = void Function(String? payload);

/// Local notification scheduling for reminders, alarms, and future modules.
class NotificationService {
  NotificationService({
    FlutterLocalNotificationsPlugin? plugin,
  }) : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;
  NotificationTapCallback? onNotificationTap;

  static const String reminderPayloadPrefix = 'reminder:';
  static const String alarmPayloadPrefix = 'alarm:';
  static const String medicinePayloadPrefix = 'medicine:';
  static const String alarmChannelId = 'productivity_pro_alarms';
  static const String medicineChannelId = 'productivity_pro_medicine';

  bool get isInitialized => _initialized;

  Future<Result<void>> init() async {
    if (_initialized) return const Success(null);

    try {
      tz_data.initializeTimeZones();
      try {
        tz.setLocalLocation(tz.local);
      } catch (_) {
        // Falls back to UTC if local timezone is unavailable.
      }

      const androidSettings =
          AndroidInitializationSettings('@mipmap/ic_launcher');
      const iosSettings = DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      );
      const initSettings = InitializationSettings(
        android: androidSettings,
        iOS: iosSettings,
      );

      await _plugin.initialize(
        initSettings,
        onDidReceiveNotificationResponse: _onResponse,
      );

      if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
        final android = _plugin.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
        await android?.createNotificationChannel(
          const AndroidNotificationChannel(
            'productivity_pro_reminders',
            'Reminders',
            description: 'Scheduled reminder notifications',
            importance: Importance.high,
          ),
        );
        await android?.createNotificationChannel(
          const AndroidNotificationChannel(
            alarmChannelId,
            'Alarms',
            description: 'Alarm notifications',
            importance: Importance.max,
            playSound: true,
            enableVibration: true,
          ),
        );
        await android?.createNotificationChannel(
          const AndroidNotificationChannel(
            'productivity_pro_default',
            'General',
            description: 'Default notifications for Productivity Pro',
            importance: Importance.high,
          ),
        );
        await android?.createNotificationChannel(
          const AndroidNotificationChannel(
            medicineChannelId,
            'Medicine',
            description: 'Daily medicine schedule alerts',
            importance: Importance.high,
          ),
        );
      }

      _initialized = true;
      return const Success(null);
    } catch (e) {
      return Failure(
        NotificationFailure(
          message: 'Failed to initialize notifications',
          cause: e,
        ),
      );
    }
  }

  void _onResponse(NotificationResponse response) {
    onNotificationTap?.call(response.payload);
  }

  static int notificationIdFor(String entityId) {
    return entityId.hashCode & 0x7fffffff;
  }

  static int snoozeNotificationIdFor(String alarmId) {
    return notificationIdFor('${alarmId}_snooze');
  }

  static String reminderPayload(String reminderId) =>
      '$reminderPayloadPrefix$reminderId';

  static String alarmPayload(String alarmId) => '$alarmPayloadPrefix$alarmId';

  static String? reminderIdFromPayload(String? payload) {
    if (payload == null || !payload.startsWith(reminderPayloadPrefix)) {
      return null;
    }
    return payload.substring(reminderPayloadPrefix.length);
  }

  static String? alarmIdFromPayload(String? payload) {
    if (payload == null || !payload.startsWith(alarmPayloadPrefix)) {
      return null;
    }
    return payload.substring(alarmPayloadPrefix.length);
  }

  static String medicinePayload(String medicineId) =>
      '$medicinePayloadPrefix$medicineId';

  static String? medicineIdFromPayload(String? payload) {
    if (payload == null || !payload.startsWith(medicinePayloadPrefix)) {
      return null;
    }
    return payload.substring(medicinePayloadPrefix.length);
  }

  static int medicineNotificationIdFor(
    String medicineId,
    MedicineTimeSlot slot,
  ) {
    return notificationIdFor('${medicineId}_${slot.name}');
  }

  /// Concrete daily fire times for morning / afternoon / night slots.
  static TimeOfDay timeForSlot(MedicineTimeSlot slot) {
    switch (slot) {
      case MedicineTimeSlot.morning:
        return const TimeOfDay(hour: 8, minute: 0);
      case MedicineTimeSlot.afternoon:
        return const TimeOfDay(hour: 13, minute: 0);
      case MedicineTimeSlot.night:
        return const TimeOfDay(hour: 20, minute: 0);
    }
  }

  Future<Result<void>> scheduleReminder(Reminder reminder) async {
    if (!_initialized) {
      return const Failure(
        NotificationFailure(message: 'NotificationService not initialized'),
      );
    }

    final id = notificationIdFor(reminder.id);
    await cancel(id);

    if (!reminder.notificationEnabled ||
        reminder.isCompleted ||
        reminder.isArchived) {
      return const Success(null);
    }

    final scheduledAt = _nextReminderFireTime(reminder);
    if (scheduledAt == null) {
      return const Success(null);
    }

    final matchComponents = switch (reminder.repeat) {
      ReminderRepeat.none => null,
      ReminderRepeat.daily => DateTimeComponents.time,
      ReminderRepeat.weekly || ReminderRepeat.custom =>
        DateTimeComponents.dayOfWeekAndTime,
      ReminderRepeat.monthly => DateTimeComponents.dayOfMonthAndTime,
    };

    return scheduleNotification(
      id: id,
      title: reminder.title,
      body: reminder.description.isEmpty
          ? 'Reminder'
          : reminder.description,
      scheduledAt: scheduledAt,
      payload: reminderPayload(reminder.id),
      matchDateTimeComponents: matchComponents,
      channelId: 'productivity_pro_reminders',
      channelName: 'Reminders',
    );
  }

  /// Schedules the next alarm occurrence (and snooze if pending).
  Future<Result<void>> scheduleAlarm(Alarm alarm) async {
    if (!_initialized) {
      return const Failure(
        NotificationFailure(message: 'NotificationService not initialized'),
      );
    }

    await cancelAlarm(alarm.id);

    if (!alarm.isEnabled) {
      return const Success(null);
    }

    final scheduledAt = alarm.nextFireDateTime();
    if (scheduledAt == null) {
      return const Success(null);
    }

    final isSnooze = alarm.snoozeUntil != null &&
        alarm.snoozeUntil!.isAfter(DateTime.now());
    final id = isSnooze
        ? snoozeNotificationIdFor(alarm.id)
        : notificationIdFor(alarm.id);

    return scheduleNotification(
      id: id,
      title: alarm.label.isEmpty ? 'Alarm' : alarm.label,
      body: 'Alarm · ${alarm.tone}',
      scheduledAt: scheduledAt,
      payload: alarmPayload(alarm.id),
      channelId: alarmChannelId,
      channelName: 'Alarms',
      isAlarm: true,
      enableVibration: alarm.vibrationEnabled,
    );
  }

  Future<Result<void>> cancelAlarm(String alarmId) async {
    await cancel(notificationIdFor(alarmId));
    return cancel(snoozeNotificationIdFor(alarmId));
  }

  /// Schedules repeating daily alerts for each active time slot.
  Future<Result<void>> scheduleMedicine(Medicine medicine) async {
    if (!_initialized) {
      return const Failure(
        NotificationFailure(message: 'NotificationService not initialized'),
      );
    }

    await cancelMedicine(medicine.id);

    if (!medicine.isActive || medicine.times.isEmpty) {
      return const Success(null);
    }

    final now = DateTime.now();
    Result<void> last = const Success(null);

    for (final slot in medicine.times) {
      final tod = timeForSlot(slot);
      var when = DateTime(
        now.year,
        now.month,
        now.day,
        tod.hour,
        tod.minute,
      );
      if (!when.isAfter(now)) {
        when = when.add(const Duration(days: 1));
      }

      final meal = medicine.mealTimingLabel;
      last = await scheduleNotification(
        id: medicineNotificationIdFor(medicine.id, slot),
        title: medicine.name,
        body: '${medicine.dosage} · ${MedicineConstants.timeSlotLabel(slot)} · $meal',
        scheduledAt: when,
        payload: medicinePayload(medicine.id),
        repeatsDaily: true,
        channelId: medicineChannelId,
        channelName: 'Medicine',
      );
    }

    return last;
  }

  Future<Result<void>> cancelMedicine(String medicineId) async {
    Result<void> last = const Success(null);
    for (final slot in MedicineTimeSlot.values) {
      last = await cancel(medicineNotificationIdFor(medicineId, slot));
    }
    return last;
  }

  DateTime? _nextReminderFireTime(Reminder reminder) {
    var when = reminder.dateTime;
    final now = DateTime.now();

    if (when.isAfter(now)) return when;

    switch (reminder.repeat) {
      case ReminderRepeat.none:
        return null;
      case ReminderRepeat.daily:
        while (!when.isAfter(now)) {
          when = when.add(const Duration(days: 1));
        }
        return when;
      case ReminderRepeat.weekly:
      case ReminderRepeat.custom:
        while (!when.isAfter(now)) {
          when = when.add(const Duration(days: 7));
        }
        return when;
      case ReminderRepeat.monthly:
        while (!when.isAfter(now)) {
          when = DateTime(
            when.year,
            when.month + 1,
            when.day,
            when.hour,
            when.minute,
          );
        }
        return when;
    }
  }

  Future<Result<void>> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledAt,
    String? payload,
    bool repeatsDaily = false,
    DateTimeComponents? matchDateTimeComponents,
    String channelId = 'productivity_pro_default',
    String channelName = 'General',
    bool isAlarm = false,
    bool enableVibration = true,
  }) async {
    if (!_initialized) {
      return const Failure(
        NotificationFailure(message: 'NotificationService not initialized'),
      );
    }

    try {
      final components = matchDateTimeComponents ??
          (repeatsDaily ? DateTimeComponents.time : null);
      final tzTime = tz.TZDateTime.from(scheduledAt, tz.local);

      await _plugin.zonedSchedule(
        id,
        title,
        body,
        tzTime,
        NotificationDetails(
          android: AndroidNotificationDetails(
            channelId,
            channelName,
            channelDescription:
                'Scheduled notifications for Productivity Pro',
            importance: isAlarm ? Importance.max : Importance.high,
            priority: isAlarm ? Priority.max : Priority.high,
            category: isAlarm
                ? AndroidNotificationCategory.alarm
                : AndroidNotificationCategory.reminder,
            fullScreenIntent: isAlarm,
            playSound: true,
            enableVibration: enableVibration,
            audioAttributesUsage: isAlarm
                ? AudioAttributesUsage.alarm
                : AudioAttributesUsage.notification,
          ),
          iOS: DarwinNotificationDetails(
            presentAlert: true,
            presentSound: true,
            interruptionLevel: isAlarm
                ? InterruptionLevel.timeSensitive
                : InterruptionLevel.active,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        matchDateTimeComponents: components,
        payload: payload,
      );
      return const Success(null);
    } catch (e) {
      return Failure(
        NotificationFailure(
          message: 'Failed to schedule notification',
          cause: e,
        ),
      );
    }
  }

  Future<Result<void>> cancelReminder(String reminderId) {
    return cancel(notificationIdFor(reminderId));
  }

  Future<Result<void>> cancel(int id) async {
    try {
      await _plugin.cancel(id);
      return const Success(null);
    } catch (e) {
      return Failure(
        NotificationFailure(
          message: 'Failed to cancel notification',
          cause: e,
        ),
      );
    }
  }

  Future<Result<void>> cancelAll() async {
    try {
      await _plugin.cancelAll();
      return const Success(null);
    } catch (e) {
      return Failure(
        NotificationFailure(
          message: 'Failed to cancel all notifications',
          cause: e,
        ),
      );
    }
  }

  @visibleForTesting
  void markInitializedForTest() => _initialized = true;
}
