import 'package:isar_community/isar.dart';

part 'transaction_entity.g.dart';

@collection
class TransactionEntity {
  Id id = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String transactionId;

  @Index(caseSensitive: false)
  late String title;

  late double amount;

  /// TransactionType name
  @Index()
  late String type;

  @Index(caseSensitive: false)
  late String category;

  @Index()
  late DateTime date;

  late DateTime createdAt;

  @Index()
  late DateTime updatedAt;
}
