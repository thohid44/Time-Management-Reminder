import 'package:isar_community/isar.dart';
import 'package:note_alarm_app/core/database/collections/reminder_entity.dart';
import 'package:note_alarm_app/core/database/database_service_io.dart';
import 'package:note_alarm_app/core/error/app_failure.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:note_alarm_app/features/reminder/data/reminder_mapper.dart';
import 'package:note_alarm_app/features/reminder/models/reminder_model.dart';

/// Offline-first Reminder persistence. UI must never access Isar directly.
class ReminderRepository {
  ReminderRepository(this._db);

  final DatabaseService _db;

  Future<Result<List<Reminder>>> getAll({bool includeArchived = true}) async {
    try {
      if (!_db.isInitialized) {
        return const Success([]);
      }

      final entities = await _db.isar.reminderEntitys.where().findAll();
      entities.sort((a, b) => a.dateTime.compareTo(b.dateTime));

      final reminders = entities
          .map(ReminderMapper.toDomain)
          .where((r) => includeArchived || !r.isArchived)
          .toList();

      return Success(reminders);
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to load reminders', cause: e),
      );
    }
  }

  Future<Result<Reminder?>> getById(String id) async {
    try {
      final entity = await _db.isar.reminderEntitys
          .filter()
          .reminderIdEqualTo(id)
          .findFirst();
      if (entity == null) return const Success(null);
      return Success(ReminderMapper.toDomain(entity));
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to get reminder', cause: e),
      );
    }
  }

  Future<Result<Reminder>> upsert(Reminder reminder) async {
    try {
      final existing = await _db.isar.reminderEntitys
          .filter()
          .reminderIdEqualTo(reminder.id)
          .findFirst();

      final toSave = reminder.copyWith(
        updatedAt: DateTime.now(),
      );
      final entity = ReminderMapper.toEntity(
        toSave,
        isarId: existing?.id,
      );

      await _db.writeTxn(() async {
        await _db.isar.reminderEntitys.put(entity);
      });

      return Success(toSave);
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to save reminder', cause: e),
      );
    }
  }

  Future<Result<void>> delete(String id) async {
    try {
      final existing = await _db.isar.reminderEntitys
          .filter()
          .reminderIdEqualTo(id)
          .findFirst();
      if (existing == null) return const Success(null);

      await _db.writeTxn(() async {
        await _db.isar.reminderEntitys.delete(existing.id);
      });
      return const Success(null);
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to delete reminder', cause: e),
      );
    }
  }

  Future<Result<List<Reminder>>> search(String query) async {
    try {
      final q = query.trim().toLowerCase();
      if (q.isEmpty) return getAll(includeArchived: false);

      final entities = await _db.isar.reminderEntitys
          .filter()
          .group(
            (g) => g
                .titleContains(q, caseSensitive: false)
                .or()
                .descriptionContains(q, caseSensitive: false)
                .or()
                .categoryContains(q, caseSensitive: false),
          )
          .findAll();

      return Success(
        entities
            .map(ReminderMapper.toDomain)
            .where((r) => !r.isArchived)
            .toList(),
      );
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to search reminders', cause: e),
      );
    }
  }
}
