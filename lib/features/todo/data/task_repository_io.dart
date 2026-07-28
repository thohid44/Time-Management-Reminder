import 'package:isar_community/isar.dart';
import 'package:note_alarm_app/core/database/collections/task_entity.dart';
import 'package:note_alarm_app/core/database/database_service_io.dart';
import 'package:note_alarm_app/core/error/app_failure.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:note_alarm_app/features/todo/data/task_mapper.dart';
import 'package:note_alarm_app/features/todo/models/task_model.dart';

class TaskRepository {
  TaskRepository(this._db);

  final DatabaseService _db;

  Future<Result<List<Task>>> getAll() async {
    try {
      if (!_db.isInitialized) return const Success([]);
      final entities = await _db.isar.taskEntitys.where().findAll();
      entities.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
      return Success(entities.map(TaskMapper.toDomain).toList());
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to load tasks', cause: e),
      );
    }
  }

  Future<Result<Task>> upsert(Task task) async {
    try {
      final existing = await _db.isar.taskEntitys
          .filter()
          .taskIdEqualTo(task.id)
          .findFirst();
      final toSave = task.copyWith(updatedAt: DateTime.now());
      final entity = TaskMapper.toEntity(toSave, isarId: existing?.id);
      await _db.writeTxn(() async {
        await _db.isar.taskEntitys.put(entity);
      });
      return Success(toSave);
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to save task', cause: e),
      );
    }
  }

  Future<Result<void>> delete(String id) async {
    try {
      final existing = await _db.isar.taskEntitys
          .filter()
          .taskIdEqualTo(id)
          .findFirst();
      if (existing == null) return const Success(null);
      await _db.writeTxn(() async {
        await _db.isar.taskEntitys.delete(existing.id);
      });
      return const Success(null);
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to delete task', cause: e),
      );
    }
  }
}
