import 'package:note_alarm_app/core/error/result.dart';

/// Web-safe no-op database. Isar is not available on web.
class DatabaseService {
  bool get isInitialized => false;

  Future<Result<void>> init() async => const Success(null);

  Future<T> writeTxn<T>(Future<T> Function() action) => action();

  Future<T> txn<T>(Future<T> Function() action) => action();

  Future<Result<void>> close() async => const Success(null);

  Future<Result<void>> deleteDatabase() async => const Success(null);
}
