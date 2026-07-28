import 'package:isar_community/isar.dart';
import 'package:note_alarm_app/core/database/collections/journal_entry_entity.dart';
import 'package:note_alarm_app/core/database/database_service_io.dart';
import 'package:note_alarm_app/core/error/app_failure.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:note_alarm_app/features/journal/data/journal_mapper.dart';
import 'package:note_alarm_app/features/journal/models/journal_model.dart';

class JournalRepository {
  JournalRepository(this._db);

  final DatabaseService _db;

  Future<Result<List<JournalEntry>>> getAll() async {
    try {
      if (!_db.isInitialized) return const Success([]);
      final entities = await _db.isar.journalEntryEntitys.where().findAll();
      entities.sort((a, b) => b.date.compareTo(a.date));
      return Success(entities.map(JournalMapper.toDomain).toList());
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to load journal entries', cause: e),
      );
    }
  }

  Future<Result<JournalEntry>> upsert(JournalEntry entry) async {
    try {
      final existing = await _db.isar.journalEntryEntitys
          .filter()
          .entryIdEqualTo(entry.id)
          .findFirst();
      final toSave = entry.copyWith(updatedAt: DateTime.now());
      final entity = JournalMapper.toEntity(toSave, isarId: existing?.id);
      await _db.writeTxn(() async {
        await _db.isar.journalEntryEntitys.put(entity);
      });
      return Success(toSave);
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to save journal entry', cause: e),
      );
    }
  }

  Future<Result<void>> delete(String id) async {
    try {
      final existing = await _db.isar.journalEntryEntitys
          .filter()
          .entryIdEqualTo(id)
          .findFirst();
      if (existing == null) return const Success(null);
      await _db.writeTxn(() async {
        await _db.isar.journalEntryEntitys.delete(existing.id);
      });
      return const Success(null);
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to delete journal entry', cause: e),
      );
    }
  }
}
