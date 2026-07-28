import 'package:note_alarm_app/core/database/database_service.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:note_alarm_app/features/expense/models/transaction_model.dart';

class TransactionRepository {
  TransactionRepository(DatabaseService db);

  Future<Result<List<Transaction>>> getAll() async => const Success([]);

  Future<Result<Transaction>> upsert(Transaction tx) async => Success(tx);

  Future<Result<void>> delete(String id) async => const Success(null);
}
