import 'package:isar_community/isar.dart';
import 'package:note_alarm_app/core/database/collections/transaction_entity.dart';
import 'package:note_alarm_app/core/database/database_service_io.dart';
import 'package:note_alarm_app/core/error/app_failure.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:note_alarm_app/features/expense/data/transaction_mapper.dart';
import 'package:note_alarm_app/features/expense/models/transaction_model.dart';

class TransactionRepository {
  TransactionRepository(this._db);

  final DatabaseService _db;

  Future<Result<List<Transaction>>> getAll() async {
    try {
      if (!_db.isInitialized) return const Success([]);
      final entities = await _db.isar.transactionEntitys.where().findAll();
      entities.sort((a, b) => b.date.compareTo(a.date));
      return Success(entities.map(TransactionMapper.toDomain).toList());
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to load transactions', cause: e),
      );
    }
  }

  Future<Result<Transaction>> upsert(Transaction tx) async {
    try {
      final existing = await _db.isar.transactionEntitys
          .filter()
          .transactionIdEqualTo(tx.id)
          .findFirst();
      final toSave = tx.copyWith(updatedAt: DateTime.now());
      final entity = TransactionMapper.toEntity(toSave, isarId: existing?.id);
      await _db.writeTxn(() async {
        await _db.isar.transactionEntitys.put(entity);
      });
      return Success(toSave);
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to save transaction', cause: e),
      );
    }
  }

  Future<Result<void>> delete(String id) async {
    try {
      final existing = await _db.isar.transactionEntitys
          .filter()
          .transactionIdEqualTo(id)
          .findFirst();
      if (existing == null) return const Success(null);
      await _db.writeTxn(() async {
        await _db.isar.transactionEntitys.delete(existing.id);
      });
      return const Success(null);
    } catch (e) {
      return Failure(
        DatabaseFailure(message: 'Failed to delete transaction', cause: e),
      );
    }
  }
}
