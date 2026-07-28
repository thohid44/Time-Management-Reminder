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
import 'package:note_alarm_app/core/error/app_failure.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:path_provider/path_provider.dart';

/// Central Isar access. Feature repositories must use this — never open Isar from UI.
class DatabaseService {
  Isar? _isar;

  static final List<CollectionSchema<dynamic>> schemas = [
    AppSettingsEntitySchema,
    ReminderEntitySchema,
    NoteEntitySchema,
    AlarmEntitySchema,
    TaskEntitySchema,
    CalendarEventEntitySchema,
    HabitEntitySchema,
    JournalEntryEntitySchema,
    TransactionEntitySchema,
    MedicineEntitySchema,
    PomodoroSessionEntitySchema,
    PomodoroSettingsEntitySchema,
  ];

  bool get isInitialized => _isar != null && _isar!.isOpen;

  Isar get isar {
    final instance = _isar;
    if (instance == null || !instance.isOpen) {
      throw StateError(
        'DatabaseService is not initialized. Call init() before use.',
      );
    }
    return instance;
  }

  Future<Result<void>> init() async {
    if (isInitialized) {
      return const Success(null);
    }

    try {
      final dir = await getApplicationDocumentsDirectory();
      _isar = await Isar.open(
        schemas,
        directory: dir.path,
        name: AppPaths.databaseName,
      );
      await _ensureDefaultSettings();
      return const Success(null);
    } catch (e) {
      return Failure(
        DatabaseFailure(
          message: 'Failed to open database',
          cause: e,
        ),
      );
    }
  }

  Future<void> _ensureDefaultSettings() async {
    final existing = await isar.appSettingsEntitys.get(0);
    if (existing != null) return;

    await isar.writeTxn(() async {
      await isar.appSettingsEntitys.put(AppSettingsEntity());
    });
  }

  /// Runs [action] inside a write transaction.
  Future<T> writeTxn<T>(Future<T> Function() action) {
    return isar.writeTxn(action);
  }

  /// Runs [action] inside a read transaction.
  Future<T> txn<T>(Future<T> Function() action) {
    return isar.txn(action);
  }

  Future<Result<void>> close() async {
    try {
      if (_isar != null && _isar!.isOpen) {
        await _isar!.close();
      }
      _isar = null;
      return const Success(null);
    } catch (e) {
      return Failure(
        DatabaseFailure(
          message: 'Failed to close database',
          cause: e,
        ),
      );
    }
  }

  /// Deletes the Isar database files. Call only when intentionally resetting.
  Future<Result<void>> deleteDatabase() async {
    try {
      if (!isInitialized) {
        final dir = await getApplicationDocumentsDirectory();
        _isar = await Isar.open(
          schemas,
          directory: dir.path,
          name: AppPaths.databaseName,
        );
      }
      await isar.close(deleteFromDisk: true);
      _isar = null;
      return const Success(null);
    } catch (e) {
      return Failure(
        DatabaseFailure(
          message: 'Failed to delete database',
          cause: e,
        ),
      );
    }
  }
}
