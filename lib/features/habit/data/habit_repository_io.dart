import 'package:isar_community/isar.dart';
import 'package:note_alarm_app/core/database/collections/habit_entity.dart';
import 'package:note_alarm_app/core/database/database_service_io.dart';
import 'package:note_alarm_app/core/error/app_failure.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:note_alarm_app/features/habit/data/habit_mapper.dart';
import 'package:note_alarm_app/features/habit/models/habit_model.dart';

class HabitRepository {
  HabitRepository(this._db);

  final DatabaseService _db;

  Future<Result<List<Habit>>> getAll() async {
    try {
      if (!_db.isInitialized) return const Success([]);
      final entities = await _db.isar.habitEntitys.where().findAll();
      return Success(entities.map(HabitMapper.toDomain).toList());
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to load habits', cause: e),
      );
    }
  }

  Future<Result<Habit>> upsert(Habit habit) async {
    try {
      final existing = await _db.isar.habitEntitys
          .filter()
          .habitIdEqualTo(habit.id)
          .findFirst();
      final toSave = habit.copyWith(updatedAt: DateTime.now());
      final entity = HabitMapper.toEntity(toSave, isarId: existing?.id);
      await _db.writeTxn(() async {
        await _db.isar.habitEntitys.put(entity);
      });
      return Success(toSave);
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to save habit', cause: e),
      );
    }
  }

  Future<Result<void>> delete(String id) async {
    try {
      final existing = await _db.isar.habitEntitys
          .filter()
          .habitIdEqualTo(id)
          .findFirst();
      if (existing == null) return const Success(null);
      await _db.writeTxn(() async {
        await _db.isar.habitEntitys.delete(existing.id);
      });
      return const Success(null);
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to delete habit', cause: e),
      );
    }
  }
}
