import 'dart:io';

import 'package:note_alarm_app/core/constants/app_paths.dart';
import 'package:note_alarm_app/core/error/app_failure.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:note_alarm_app/core/services/attachment_type.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';

/// Copies attachment files into local app storage and returns the saved path.
/// Only local paths should be stored in the database.
class AttachmentService {
  AttachmentService({Uuid? uuid}) : _uuid = uuid ?? const Uuid();

  final Uuid _uuid;
  Directory? _rootDir;

  Future<Directory> _documentsRoot() async {
    if (_rootDir != null) return _rootDir!;
    final docs = await getApplicationDocumentsDirectory();
    _rootDir = docs;
    return docs;
  }

  String _subdirFor(AttachmentType type) {
    return switch (type) {
      AttachmentType.image => AppPaths.images,
      AttachmentType.voice => AppPaths.voice,
      AttachmentType.pdf => AppPaths.pdf,
    };
  }

  Future<Result<void>> ensureDirectories() async {
    try {
      final root = await _documentsRoot();
      final dirs = [
        AppPaths.images,
        AppPaths.voice,
        AppPaths.pdf,
        AppPaths.backups,
      ];
      for (final relative in dirs) {
        final dir = Directory(p.join(root.path, relative));
        if (!await dir.exists()) {
          await dir.create(recursive: true);
        }
      }
      return const Success(null);
    } catch (e) {
      return Failure(
        AttachmentFailure(
          message: 'Failed to create attachment directories',
          cause: e,
        ),
      );
    }
  }

  /// Copies [sourcePath] into the typed attachment folder. Returns the new local path.
  Future<Result<String>> saveAttachment({
    required String sourcePath,
    required AttachmentType type,
    String? preferredFileName,
  }) async {
    try {
      final source = File(sourcePath);
      if (!await source.exists()) {
        return const Failure(
          AttachmentFailure(message: 'Source file does not exist'),
        );
      }

      final dirsResult = await ensureDirectories();
      if (dirsResult.isFailure) {
        return Failure(dirsResult.failureOrNull!);
      }

      final root = await _documentsRoot();
      final extension = p.extension(sourcePath);
      final fileName = preferredFileName ??
          '${_uuid.v4()}${extension.isEmpty ? '' : extension}';
      final destPath = p.join(root.path, _subdirFor(type), fileName);
      await source.copy(destPath);
      return Success(destPath);
    } catch (e) {
      return Failure(
        AttachmentFailure(
          message: 'Failed to save attachment',
          cause: e,
        ),
      );
    }
  }

  Future<Result<void>> deleteAttachment(String localPath) async {
    try {
      final file = File(localPath);
      if (await file.exists()) {
        await file.delete();
      }
      return const Success(null);
    } catch (e) {
      return Failure(
        AttachmentFailure(
          message: 'Failed to delete attachment',
          cause: e,
        ),
      );
    }
  }

  Future<bool> exists(String localPath) async {
    return File(localPath).exists();
  }
}
