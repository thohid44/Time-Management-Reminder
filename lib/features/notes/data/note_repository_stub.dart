import 'package:note_alarm_app/core/database/database_service.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:note_alarm_app/features/notes/models/note_model.dart';

class NoteRepository {
  NoteRepository(DatabaseService db);

  Future<Result<List<Note>>> getAll() async => const Success([]);

  Future<Result<Note?>> getById(String id) async => const Success(null);

  Future<Result<Note>> upsert(Note note) async => Success(note);

  Future<Result<void>> delete(String id) async => const Success(null);

  Future<Result<List<Note>>> search(String query) async => const Success([]);
}
