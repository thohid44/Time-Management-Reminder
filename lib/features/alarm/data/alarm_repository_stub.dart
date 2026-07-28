import 'package:note_alarm_app/core/database/database_service.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:note_alarm_app/features/alarm/models/alarm_model.dart';

class AlarmRepository {
  AlarmRepository(DatabaseService db);

  Future<Result<List<Alarm>>> getAll() async => const Success([]);

  Future<Result<Alarm?>> getById(String id) async => const Success(null);

  Future<Result<Alarm>> upsert(Alarm alarm) async => Success(alarm);

  Future<Result<void>> delete(String id) async => const Success(null);
}
