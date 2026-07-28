import 'package:note_alarm_app/core/database/database_service.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:note_alarm_app/features/journal/models/journal_model.dart';

class JournalRepository {
  JournalRepository(DatabaseService db);

  Future<Result<List<JournalEntry>>> getAll() async => const Success([]);

  Future<Result<JournalEntry>> upsert(JournalEntry entry) async =>
      Success(entry);

  Future<Result<void>> delete(String id) async => const Success(null);
}
