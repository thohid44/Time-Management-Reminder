import 'dart:convert';
import 'dart:io';

import 'package:isar_community/isar.dart';
import 'package:note_alarm_app/core/constants/app_paths.dart';
import 'package:note_alarm_app/core/database/collections/alarm_entity.dart';
import 'package:note_alarm_app/core/database/collections/app_settings_entity.dart';
import 'package:note_alarm_app/core/database/collections/calendar_event_entity.dart';
import 'package:note_alarm_app/core/database/collections/habit_entity.dart';
import 'package:note_alarm_app/core/database/collections/journal_entry_entity.dart';
import 'package:note_alarm_app/core/database/collections/medicine_entity.dart';
import 'package:note_alarm_app/core/database/collections/note_entity.dart';
import 'package:note_alarm_app/core/database/collections/pomodoro_session_entity.dart';
import 'package:note_alarm_app/core/database/collections/pomodoro_settings_entity.dart';
import 'package:note_alarm_app/core/database/collections/reminder_entity.dart';
import 'package:note_alarm_app/core/database/collections/task_entity.dart';
import 'package:note_alarm_app/core/database/collections/transaction_entity.dart';
import 'package:note_alarm_app/core/database/database_service_io.dart';
import 'package:note_alarm_app/core/error/app_failure.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Exports / imports all Isar collections as a single JSON backup file.
class BackupService {
  BackupService(this._db);

  final DatabaseService _db;

  static const int formatVersion = 1;
  static const String filePrefix = 'productivity_pro_backup_';

  Future<Directory> _backupsDir() async {
    final docs = await getApplicationDocumentsDirectory();
    final dir = Directory(p.join(docs.path, AppPaths.backups));
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  Future<Result<String>> exportToJson({String? preferredFileName}) async {
    try {
      if (!_db.isInitialized) {
        return const Failure(
          StorageFailure(message: 'Database is not initialized'),
        );
      }

      final payload = await _buildPayload();
      final dir = await _backupsDir();
      final stamp = DateTime.now()
          .toIso8601String()
          .replaceAll(':', '-')
          .replaceAll('.', '-');
      final name = preferredFileName ?? '$filePrefix$stamp.json';
      final file = File(p.join(dir.path, name));
      await file.writeAsString(
        const JsonEncoder.withIndent('  ').convert(payload),
      );
      return Success(file.path);
    } catch (e) {
      return Failure(
        StorageFailure(message: 'Failed to export backup', cause: e),
      );
    }
  }

  Future<Result<void>> importFromJson(String filePath) async {
    try {
      if (!_db.isInitialized) {
        return const Failure(
          StorageFailure(message: 'Database is not initialized'),
        );
      }

      final file = File(filePath);
      if (!await file.exists()) {
        return const Failure(
          StorageFailure(message: 'Backup file does not exist'),
        );
      }

      final decoded = jsonDecode(await file.readAsString());
      if (decoded is! Map<String, dynamic>) {
        return const Failure(
          StorageFailure(message: 'Invalid backup file format'),
        );
      }

      await _applyPayload(decoded);
      return const Success(null);
    } catch (e) {
      return Failure(
        StorageFailure(message: 'Failed to import backup', cause: e),
      );
    }
  }

  Future<Result<List<String>>> listBackups() async {
    try {
      final dir = await _backupsDir();
      final files = dir
          .listSync()
          .whereType<File>()
          .where((f) => f.path.toLowerCase().endsWith('.json'))
          .toList()
        ..sort((a, b) => b.lastModifiedSync().compareTo(a.lastModifiedSync()));
      return Success(files.map((f) => f.path).toList());
    } catch (e) {
      return Failure(
        StorageFailure(message: 'Failed to list backups', cause: e),
      );
    }
  }

  Future<Result<String?>> latestBackup() async {
    final listed = await listBackups();
    return listed.map((files) => files.isEmpty ? null : files.first);
  }

  Future<Map<String, dynamic>> _buildPayload() async {
    final isar = _db.isar;
    return {
      'version': formatVersion,
      'exportedAt': DateTime.now().toIso8601String(),
      'app': 'productivity_pro',
      'settings': (await isar.appSettingsEntitys.get(0)) == null
          ? null
          : _settingsToMap((await isar.appSettingsEntitys.get(0))!),
      'notes': [
        for (final e in await isar.noteEntitys.where().findAll())
          _noteToMap(e),
      ],
      'reminders': [
        for (final e in await isar.reminderEntitys.where().findAll())
          _reminderToMap(e),
      ],
      'alarms': [
        for (final e in await isar.alarmEntitys.where().findAll())
          _alarmToMap(e),
      ],
      'tasks': [
        for (final e in await isar.taskEntitys.where().findAll())
          _taskToMap(e),
      ],
      'calendarEvents': [
        for (final e in await isar.calendarEventEntitys.where().findAll())
          _calendarToMap(e),
      ],
      'habits': [
        for (final e in await isar.habitEntitys.where().findAll())
          _habitToMap(e),
      ],
      'journalEntries': [
        for (final e in await isar.journalEntryEntitys.where().findAll())
          _journalToMap(e),
      ],
      'transactions': [
        for (final e in await isar.transactionEntitys.where().findAll())
          _transactionToMap(e),
      ],
      'medicines': [
        for (final e in await isar.medicineEntitys.where().findAll())
          _medicineToMap(e),
      ],
      'pomodoroSessions': [
        for (final e in await isar.pomodoroSessionEntitys.where().findAll())
          _pomodoroSessionToMap(e),
      ],
      'pomodoroSettings': (await isar.pomodoroSettingsEntitys.get(0)) == null
          ? null
          : _pomodoroSettingsToMap(
              (await isar.pomodoroSettingsEntitys.get(0))!,
            ),
    };
  }

  Future<void> _applyPayload(Map<String, dynamic> payload) async {
    final isar = _db.isar;
    await isar.writeTxn(() async {
      await isar.noteEntitys.clear();
      await isar.reminderEntitys.clear();
      await isar.alarmEntitys.clear();
      await isar.taskEntitys.clear();
      await isar.calendarEventEntitys.clear();
      await isar.habitEntitys.clear();
      await isar.journalEntryEntitys.clear();
      await isar.transactionEntitys.clear();
      await isar.medicineEntitys.clear();
      await isar.pomodoroSessionEntitys.clear();

      final settingsMap = payload['settings'];
      if (settingsMap is Map<String, dynamic>) {
        await isar.appSettingsEntitys.put(_settingsFromMap(settingsMap));
      }

      final pomodoroSettingsMap = payload['pomodoroSettings'];
      if (pomodoroSettingsMap is Map<String, dynamic>) {
        await isar.pomodoroSettingsEntitys
            .put(_pomodoroSettingsFromMap(pomodoroSettingsMap));
      }

      for (final item in _asMapList(payload['notes'])) {
        await isar.noteEntitys.put(_noteFromMap(item));
      }
      for (final item in _asMapList(payload['reminders'])) {
        await isar.reminderEntitys.put(_reminderFromMap(item));
      }
      for (final item in _asMapList(payload['alarms'])) {
        await isar.alarmEntitys.put(_alarmFromMap(item));
      }
      for (final item in _asMapList(payload['tasks'])) {
        await isar.taskEntitys.put(_taskFromMap(item));
      }
      for (final item in _asMapList(payload['calendarEvents'])) {
        await isar.calendarEventEntitys.put(_calendarFromMap(item));
      }
      for (final item in _asMapList(payload['habits'])) {
        await isar.habitEntitys.put(_habitFromMap(item));
      }
      for (final item in _asMapList(payload['journalEntries'])) {
        await isar.journalEntryEntitys.put(_journalFromMap(item));
      }
      for (final item in _asMapList(payload['transactions'])) {
        await isar.transactionEntitys.put(_transactionFromMap(item));
      }
      for (final item in _asMapList(payload['medicines'])) {
        await isar.medicineEntitys.put(_medicineFromMap(item));
      }
      for (final item in _asMapList(payload['pomodoroSessions'])) {
        await isar.pomodoroSessionEntitys.put(_pomodoroSessionFromMap(item));
      }
    });
  }

  static List<Map<String, dynamic>> _asMapList(Object? value) {
    if (value is! List) return const [];
    return [
      for (final item in value)
        if (item is Map<String, dynamic>) item,
    ];
  }

  static String? _iso(DateTime? value) => value?.toIso8601String();

  static DateTime _dt(Object? value, [DateTime? fallback]) {
    if (value is String && value.isNotEmpty) {
      return DateTime.parse(value);
    }
    return fallback ?? DateTime.now();
  }

  static DateTime? _dtOrNull(Object? value) {
    if (value is String && value.isNotEmpty) return DateTime.parse(value);
    return null;
  }

  static Map<String, dynamic> _settingsToMap(AppSettingsEntity e) => {
        'themeMode': e.themeMode,
        'language': e.language,
        'remindersEnabled': e.remindersEnabled,
        'alarmsEnabled': e.alarmsEnabled,
        'medicineEnabled': e.medicineEnabled,
        'dailyDigest': e.dailyDigest,
        'appLockEnabled': e.appLockEnabled,
        'backupEnabled': e.backupEnabled,
        'userName': e.userName,
        'userEmail': e.userEmail,
      };

  static AppSettingsEntity _settingsFromMap(Map<String, dynamic> m) {
    return AppSettingsEntity()
      ..id = 0
      ..themeMode = m['themeMode'] as String? ?? 'system'
      ..language = m['language'] as String? ?? 'English'
      ..remindersEnabled = m['remindersEnabled'] as bool? ?? true
      ..alarmsEnabled = m['alarmsEnabled'] as bool? ?? true
      ..medicineEnabled = m['medicineEnabled'] as bool? ?? true
      ..dailyDigest = m['dailyDigest'] as bool? ?? false
      ..appLockEnabled = m['appLockEnabled'] as bool? ?? false
      ..backupEnabled = m['backupEnabled'] as bool? ?? false
      ..userName = m['userName'] as String? ?? 'Alex Rivera'
      ..userEmail = m['userEmail'] as String? ?? 'alex@productivitypro.app';
  }

  static Map<String, dynamic> _noteToMap(NoteEntity e) => {
        'noteId': e.noteId,
        'title': e.title,
        'content': e.content,
        'category': e.category,
        'tags': e.tags,
        'colorValue': e.colorValue,
        'createdAt': _iso(e.createdAt),
        'updatedAt': _iso(e.updatedAt),
        'isPinned': e.isPinned,
        'isFavorite': e.isFavorite,
        'isLocked': e.isLocked,
        'isChecklist': e.isChecklist,
        'hasRichText': e.hasRichText,
        'hasVoice': e.hasVoice,
        'hasImage': e.hasImage,
        'hasPdf': e.hasPdf,
        'isArchived': e.isArchived,
        'isTrashed': e.isTrashed,
        'linkedAlarmId': e.linkedAlarmId,
        'imagePath': e.imagePath,
        'voicePath': e.voicePath,
        'pdfPath': e.pdfPath,
        'trashedAt': _iso(e.trashedAt),
      };

  static NoteEntity _noteFromMap(Map<String, dynamic> m) {
    return NoteEntity()
      ..noteId = m['noteId'] as String
      ..title = m['title'] as String? ?? ''
      ..content = m['content'] as String? ?? ''
      ..category = m['category'] as String? ?? ''
      ..tags = List<String>.from(m['tags'] as List? ?? const [])
      ..colorValue = m['colorValue'] as int? ?? 0
      ..createdAt = _dt(m['createdAt'])
      ..updatedAt = _dt(m['updatedAt'])
      ..isPinned = m['isPinned'] as bool? ?? false
      ..isFavorite = m['isFavorite'] as bool? ?? false
      ..isLocked = m['isLocked'] as bool? ?? false
      ..isChecklist = m['isChecklist'] as bool? ?? false
      ..hasRichText = m['hasRichText'] as bool? ?? false
      ..hasVoice = m['hasVoice'] as bool? ?? false
      ..hasImage = m['hasImage'] as bool? ?? false
      ..hasPdf = m['hasPdf'] as bool? ?? false
      ..isArchived = m['isArchived'] as bool? ?? false
      ..isTrashed = m['isTrashed'] as bool? ?? false
      ..linkedAlarmId = m['linkedAlarmId'] as String?
      ..imagePath = m['imagePath'] as String?
      ..voicePath = m['voicePath'] as String?
      ..pdfPath = m['pdfPath'] as String?
      ..trashedAt = _dtOrNull(m['trashedAt']);
  }

  static Map<String, dynamic> _reminderToMap(ReminderEntity e) => {
        'reminderId': e.reminderId,
        'title': e.title,
        'description': e.description,
        'dateTime': _iso(e.dateTime),
        'repeat': e.repeat,
        'priority': e.priority,
        'category': e.category,
        'colorValue': e.colorValue,
        'createdAt': _iso(e.createdAt),
        'updatedAt': _iso(e.updatedAt),
        'location': e.location,
        'notificationEnabled': e.notificationEnabled,
        'isCompleted': e.isCompleted,
        'isArchived': e.isArchived,
        'hasImage': e.hasImage,
        'hasVoice': e.hasVoice,
        'hasPdf': e.hasPdf,
        'imagePath': e.imagePath,
        'voicePath': e.voicePath,
        'pdfPath': e.pdfPath,
      };

  static ReminderEntity _reminderFromMap(Map<String, dynamic> m) {
    return ReminderEntity()
      ..reminderId = m['reminderId'] as String
      ..title = m['title'] as String? ?? ''
      ..description = m['description'] as String? ?? ''
      ..dateTime = _dt(m['dateTime'])
      ..repeat = m['repeat'] as String? ?? 'none'
      ..priority = m['priority'] as String? ?? 'medium'
      ..category = m['category'] as String? ?? ''
      ..colorValue = m['colorValue'] as int? ?? 0
      ..createdAt = _dt(m['createdAt'])
      ..updatedAt = _dt(m['updatedAt'])
      ..location = m['location'] as String?
      ..notificationEnabled = m['notificationEnabled'] as bool? ?? true
      ..isCompleted = m['isCompleted'] as bool? ?? false
      ..isArchived = m['isArchived'] as bool? ?? false
      ..hasImage = m['hasImage'] as bool? ?? false
      ..hasVoice = m['hasVoice'] as bool? ?? false
      ..hasPdf = m['hasPdf'] as bool? ?? false
      ..imagePath = m['imagePath'] as String?
      ..voicePath = m['voicePath'] as String?
      ..pdfPath = m['pdfPath'] as String?;
  }

  static Map<String, dynamic> _alarmToMap(AlarmEntity e) => {
        'alarmId': e.alarmId,
        'hour': e.hour,
        'minute': e.minute,
        'label': e.label,
        'repeatDays': e.repeatDays,
        'createdAt': _iso(e.createdAt),
        'updatedAt': _iso(e.updatedAt),
        'isEnabled': e.isEnabled,
        'tone': e.tone,
        'vibrationEnabled': e.vibrationEnabled,
        'snoozeMinutes': e.snoozeMinutes,
        'mathChallengeEnabled': e.mathChallengeEnabled,
        'customRepeat': e.customRepeat,
        'linkedNoteId': e.linkedNoteId,
        'snoozeUntil': _iso(e.snoozeUntil),
      };

  static AlarmEntity _alarmFromMap(Map<String, dynamic> m) {
    return AlarmEntity()
      ..alarmId = m['alarmId'] as String
      ..hour = m['hour'] as int? ?? 0
      ..minute = m['minute'] as int? ?? 0
      ..label = m['label'] as String? ?? ''
      ..repeatDays = List<int>.from(m['repeatDays'] as List? ?? const [])
      ..createdAt = _dt(m['createdAt'])
      ..updatedAt = _dt(m['updatedAt'])
      ..isEnabled = m['isEnabled'] as bool? ?? true
      ..tone = m['tone'] as String? ?? 'Default'
      ..vibrationEnabled = m['vibrationEnabled'] as bool? ?? true
      ..snoozeMinutes = m['snoozeMinutes'] as int? ?? 10
      ..mathChallengeEnabled = m['mathChallengeEnabled'] as bool? ?? false
      ..customRepeat = m['customRepeat'] as bool? ?? false
      ..linkedNoteId = m['linkedNoteId'] as String?
      ..snoozeUntil = _dtOrNull(m['snoozeUntil']);
  }

  static Map<String, dynamic> _taskToMap(TaskEntity e) => {
        'taskId': e.taskId,
        'title': e.title,
        'priority': e.priority,
        'category': e.category,
        'createdAt': _iso(e.createdAt),
        'updatedAt': _iso(e.updatedAt),
        'dueDate': _iso(e.dueDate),
        'isCompleted': e.isCompleted,
        'progress': e.progress,
        'repeat': e.repeat,
        'isArchived': e.isArchived,
      };

  static TaskEntity _taskFromMap(Map<String, dynamic> m) {
    return TaskEntity()
      ..taskId = m['taskId'] as String
      ..title = m['title'] as String? ?? ''
      ..priority = m['priority'] as String? ?? 'medium'
      ..category = m['category'] as String? ?? ''
      ..createdAt = _dt(m['createdAt'])
      ..updatedAt = _dt(m['updatedAt'])
      ..dueDate = _dtOrNull(m['dueDate'])
      ..isCompleted = m['isCompleted'] as bool? ?? false
      ..progress = (m['progress'] as num?)?.toDouble() ?? 0
      ..repeat = m['repeat'] as String? ?? 'none'
      ..isArchived = m['isArchived'] as bool? ?? false;
  }

  static Map<String, dynamic> _calendarToMap(CalendarEventEntity e) => {
        'eventId': e.eventId,
        'title': e.title,
        'date': _iso(e.date),
        'hour': e.hour,
        'minute': e.minute,
        'colorValue': e.colorValue,
        'type': e.type,
        'description': e.description,
        'location': e.location,
        'createdAt': _iso(e.createdAt),
        'updatedAt': _iso(e.updatedAt),
      };

  static CalendarEventEntity _calendarFromMap(Map<String, dynamic> m) {
    return CalendarEventEntity()
      ..eventId = m['eventId'] as String
      ..title = m['title'] as String? ?? ''
      ..date = _dt(m['date'])
      ..hour = m['hour'] as int? ?? 0
      ..minute = m['minute'] as int? ?? 0
      ..colorValue = m['colorValue'] as int? ?? 0
      ..type = m['type'] as String? ?? 'event'
      ..description = m['description'] as String?
      ..location = m['location'] as String?
      ..createdAt = _dt(m['createdAt'])
      ..updatedAt = _dt(m['updatedAt']);
  }

  static Map<String, dynamic> _habitToMap(HabitEntity e) => {
        'habitId': e.habitId,
        'name': e.name,
        'iconCodePoint': e.iconCodePoint,
        'colorValue': e.colorValue,
        'todayCount': e.todayCount,
        'weeklyStreak': e.weeklyStreak,
        'bestStreak': e.bestStreak,
        'monthlyProgress': e.monthlyProgress,
        'targetPerDay': e.targetPerDay,
        'weeklyCompletion': e.weeklyCompletion,
        'frequency': e.frequency,
        'createdAt': _iso(e.createdAt),
        'updatedAt': _iso(e.updatedAt),
        'lastTrackedDate': _iso(e.lastTrackedDate),
      };

  static HabitEntity _habitFromMap(Map<String, dynamic> m) {
    return HabitEntity()
      ..habitId = m['habitId'] as String
      ..name = m['name'] as String? ?? ''
      ..iconCodePoint = m['iconCodePoint'] as int? ?? 0
      ..colorValue = m['colorValue'] as int? ?? 0
      ..todayCount = m['todayCount'] as int? ?? 0
      ..weeklyStreak = m['weeklyStreak'] as int? ?? 0
      ..bestStreak = m['bestStreak'] as int? ?? 0
      ..monthlyProgress = (m['monthlyProgress'] as num?)?.toDouble() ?? 0
      ..targetPerDay = m['targetPerDay'] as int? ?? 1
      ..weeklyCompletion = List<double>.from(
        (m['weeklyCompletion'] as List? ?? const []).map(
          (e) => (e as num).toDouble(),
        ),
      )
      ..frequency = m['frequency'] as String? ?? 'daily'
      ..createdAt = _dt(m['createdAt'])
      ..updatedAt = _dt(m['updatedAt'])
      ..lastTrackedDate = _dtOrNull(m['lastTrackedDate']);
  }

  static Map<String, dynamic> _journalToMap(JournalEntryEntity e) => {
        'entryId': e.entryId,
        'date': _iso(e.date),
        'content': e.content,
        'mood': e.mood,
        'hasImage': e.hasImage,
        'hasVoice': e.hasVoice,
        'imagePath': e.imagePath,
        'voicePath': e.voicePath,
        'createdAt': _iso(e.createdAt),
        'updatedAt': _iso(e.updatedAt),
      };

  static JournalEntryEntity _journalFromMap(Map<String, dynamic> m) {
    return JournalEntryEntity()
      ..entryId = m['entryId'] as String
      ..date = _dt(m['date'])
      ..content = m['content'] as String? ?? ''
      ..mood = m['mood'] as String? ?? 'neutral'
      ..hasImage = m['hasImage'] as bool? ?? false
      ..hasVoice = m['hasVoice'] as bool? ?? false
      ..imagePath = m['imagePath'] as String?
      ..voicePath = m['voicePath'] as String?
      ..createdAt = _dt(m['createdAt'])
      ..updatedAt = _dt(m['updatedAt']);
  }

  static Map<String, dynamic> _transactionToMap(TransactionEntity e) => {
        'transactionId': e.transactionId,
        'title': e.title,
        'amount': e.amount,
        'type': e.type,
        'category': e.category,
        'date': _iso(e.date),
        'createdAt': _iso(e.createdAt),
        'updatedAt': _iso(e.updatedAt),
      };

  static TransactionEntity _transactionFromMap(Map<String, dynamic> m) {
    return TransactionEntity()
      ..transactionId = m['transactionId'] as String
      ..title = m['title'] as String? ?? ''
      ..amount = (m['amount'] as num?)?.toDouble() ?? 0
      ..type = m['type'] as String? ?? 'expense'
      ..category = m['category'] as String? ?? ''
      ..date = _dt(m['date'])
      ..createdAt = _dt(m['createdAt'])
      ..updatedAt = _dt(m['updatedAt']);
  }

  static Map<String, dynamic> _medicineToMap(MedicineEntity e) => {
        'medicineId': e.medicineId,
        'name': e.name,
        'dosage': e.dosage,
        'times': e.times,
        'mealTiming': e.mealTiming,
        'isActive': e.isActive,
        'notes': e.notes,
        'createdAt': _iso(e.createdAt),
      };

  static MedicineEntity _medicineFromMap(Map<String, dynamic> m) {
    return MedicineEntity()
      ..medicineId = m['medicineId'] as String
      ..name = m['name'] as String? ?? ''
      ..dosage = m['dosage'] as String? ?? ''
      ..times = List<String>.from(m['times'] as List? ?? const [])
      ..mealTiming = m['mealTiming'] as String? ?? 'anytime'
      ..isActive = m['isActive'] as bool? ?? true
      ..notes = m['notes'] as String?
      ..createdAt = _dt(m['createdAt']);
  }

  static Map<String, dynamic> _pomodoroSessionToMap(PomodoroSessionEntity e) => {
        'sessionId': e.sessionId,
        'completedAt': _iso(e.completedAt),
        'focusMinutes': e.focusMinutes,
      };

  static PomodoroSessionEntity _pomodoroSessionFromMap(Map<String, dynamic> m) {
    return PomodoroSessionEntity()
      ..sessionId = m['sessionId'] as String
      ..completedAt = _dt(m['completedAt'])
      ..focusMinutes = m['focusMinutes'] as int? ?? 25;
  }

  static Map<String, dynamic> _pomodoroSettingsToMap(PomodoroSettingsEntity e) =>
      {
        'focusMinutes': e.focusMinutes,
        'shortBreakMinutes': e.shortBreakMinutes,
        'completedFocusCount': e.completedFocusCount,
      };

  static PomodoroSettingsEntity _pomodoroSettingsFromMap(
    Map<String, dynamic> m,
  ) {
    return PomodoroSettingsEntity()
      ..id = 0
      ..focusMinutes = m['focusMinutes'] as int? ?? 25
      ..shortBreakMinutes = m['shortBreakMinutes'] as int? ?? 5
      ..completedFocusCount = m['completedFocusCount'] as int? ?? 0;
  }
}
