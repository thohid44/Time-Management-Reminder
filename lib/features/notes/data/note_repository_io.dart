import 'package:isar_community/isar.dart';
import 'package:note_alarm_app/core/database/collections/note_entity.dart';
import 'package:note_alarm_app/core/database/database_service_io.dart';
import 'package:note_alarm_app/core/error/app_failure.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:note_alarm_app/features/notes/data/note_mapper.dart';
import 'package:note_alarm_app/features/notes/models/note_model.dart';

/// Offline-first Notes persistence. UI must never access Isar directly.
class NoteRepository {
  NoteRepository(this._db);

  final DatabaseService _db;

  Future<Result<List<Note>>> getAll() async {
    try {
      if (!_db.isInitialized) {
        return const Success([]);
      }

      final entities = await _db.isar.noteEntitys.where().findAll();
      entities.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
      return Success(entities.map(NoteMapper.toDomain).toList());
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to load notes', cause: e),
      );
    }
  }

  Future<Result<Note?>> getById(String id) async {
    try {
      final entity = await _db.isar.noteEntitys
          .filter()
          .noteIdEqualTo(id)
          .findFirst();
      if (entity == null) return const Success(null);
      return Success(NoteMapper.toDomain(entity));
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to get note', cause: e),
      );
    }
  }

  Future<Result<Note>> upsert(Note note) async {
    try {
      final existing = await _db.isar.noteEntitys
          .filter()
          .noteIdEqualTo(note.id)
          .findFirst();

      final toSave = note.copyWith(updatedAt: DateTime.now());
      final entity = NoteMapper.toEntity(toSave, isarId: existing?.id);

      await _db.writeTxn(() async {
        await _db.isar.noteEntitys.put(entity);
      });

      return Success(toSave);
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to save note', cause: e),
      );
    }
  }

  Future<Result<void>> delete(String id) async {
    try {
      final existing = await _db.isar.noteEntitys
          .filter()
          .noteIdEqualTo(id)
          .findFirst();
      if (existing == null) return const Success(null);

      await _db.writeTxn(() async {
        await _db.isar.noteEntitys.delete(existing.id);
      });
      return const Success(null);
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to delete note', cause: e),
      );
    }
  }

  Future<Result<List<Note>>> search(String query) async {
    try {
      final q = query.trim().toLowerCase();
      if (q.isEmpty) {
        final all = await getAll();
        return all.map(
          (notes) => notes.where((n) => !n.isTrashed && !n.isArchived).toList(),
        );
      }

      final entities = await _db.isar.noteEntitys
          .filter()
          .group(
            (g) => g
                .titleContains(q, caseSensitive: false)
                .or()
                .contentContains(q, caseSensitive: false)
                .or()
                .categoryContains(q, caseSensitive: false),
          )
          .findAll();

      final notes = entities
          .map(NoteMapper.toDomain)
          .where((n) {
            if (n.isTrashed || n.isArchived) return false;
            return n.title.toLowerCase().contains(q) ||
                n.content.toLowerCase().contains(q) ||
                n.category.toLowerCase().contains(q) ||
                n.tags.any((t) => t.toLowerCase().contains(q));
          })
          .toList();

      return Success(notes);
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to search notes', cause: e),
      );
    }
  }
}
