import 'package:note_alarm_app/core/database/database_service.dart';
import 'package:note_alarm_app/core/error/app_failure.dart';
import 'package:note_alarm_app/core/error/result.dart';

/// Web stub — JSON backup is available on mobile/desktop only.
class BackupService {
  BackupService(DatabaseService db);

  Future<Result<String>> exportToJson({String? preferredFileName}) async {
    return const Failure(
      StorageFailure(message: 'Backup is not available on web'),
    );
  }

  Future<Result<void>> importFromJson(String filePath) async {
    return const Failure(
      StorageFailure(message: 'Backup is not available on web'),
    );
  }

  Future<Result<List<String>>> listBackups() async => const Success([]);

  Future<Result<String?>> latestBackup() async => const Success(null);
}
