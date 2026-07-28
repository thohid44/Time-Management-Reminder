import 'package:note_alarm_app/core/database/database_service.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:note_alarm_app/features/reminder/models/reminder_model.dart';

class ReminderRepository {
  ReminderRepository(DatabaseService db);

  Future<Result<List<Reminder>>> getAll({bool includeArchived = true}) async =>
      const Success([]);

  Future<Result<Reminder?>> getById(String id) async => const Success(null);

  Future<Result<Reminder>> upsert(Reminder reminder) async => Success(reminder);

  Future<Result<void>> delete(String id) async => const Success(null);

  Future<Result<List<Reminder>>> search(String query) async =>
      const Success([]);
}
