import 'package:note_alarm_app/core/database/collections/transaction_entity.dart';
import 'package:note_alarm_app/features/expense/models/transaction_model.dart';

abstract final class TransactionMapper {
  static Transaction toDomain(TransactionEntity entity) {
    return Transaction(
      id: entity.transactionId,
      title: entity.title,
      amount: entity.amount,
      type: TransactionType.values.firstWhere(
        (e) => e.name == entity.type,
        orElse: () => TransactionType.expense,
      ),
      category: entity.category,
      date: entity.date,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  static TransactionEntity toEntity(Transaction tx, {int? isarId}) {
    final now = DateTime.now();
    final entity = TransactionEntity()
      ..transactionId = tx.id
      ..title = tx.title
      ..amount = tx.amount
      ..type = tx.type.name
      ..category = tx.category
      ..date = tx.date
      ..createdAt = tx.createdAt ?? now
      ..updatedAt = tx.updatedAt ?? now;

    if (isarId != null) entity.id = isarId;
    return entity;
  }
}
