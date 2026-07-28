import 'package:note_alarm_app/core/database/database_service.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:note_alarm_app/features/habit/models/habit_model.dart';

class HabitRepository {
  HabitRepository(DatabaseService db);

  Future<Result<List<Habit>>> getAll() async => const Success([]);

  Future<Result<Habit>> upsert(Habit habit) async => Success(habit);

  Future<Result<void>> delete(String id) async => const Success(null);
}
