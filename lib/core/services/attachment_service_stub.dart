import 'package:note_alarm_app/core/error/app_failure.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:note_alarm_app/core/services/attachment_type.dart';

/// Web stub — attachments are not persisted on web.
class AttachmentService {
  AttachmentService({Object? uuid});

  Future<Result<void>> ensureDirectories() async => const Success(null);

  Future<Result<String>> saveAttachment({
    required String sourcePath,
    required AttachmentType type,
    String? preferredFileName,
  }) async {
    return const Failure(
      AttachmentFailure(message: 'Attachments are not available on web'),
    );
  }

  Future<Result<void>> deleteAttachment(String localPath) async =>
      const Success(null);

  Future<bool> exists(String localPath) async => false;
}
