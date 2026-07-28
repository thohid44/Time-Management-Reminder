import 'package:note_alarm_app/core/database/database_service.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:note_alarm_app/features/medicine/models/medicine_model.dart';

class MedicineRepository {
  MedicineRepository(DatabaseService db);

  Future<Result<List<Medicine>>> getAll() async => const Success([]);

  Future<Result<Medicine>> upsert(Medicine medicine) async => Success(medicine);

  Future<Result<void>> delete(String id) async => const Success(null);
}
