import 'package:note_alarm_app/core/database/database_service.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:note_alarm_app/features/todo/models/task_model.dart';

class TaskRepository {
  TaskRepository(DatabaseService db);

  Future<Result<List<Task>>> getAll() async => const Success([]);

  Future<Result<Task>> upsert(Task task) async => Success(task);

  Future<Result<void>> delete(String id) async => const Success(null);
}
