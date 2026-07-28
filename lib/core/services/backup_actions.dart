import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:note_alarm_app/core/di/service_locator.dart';
import 'package:note_alarm_app/core/services/app_data_reloader.dart';
import 'package:note_alarm_app/core/services/backup_service.dart';
import 'package:note_alarm_app/core/widgets/app_snack_bar.dart';
import 'package:share_plus/share_plus.dart';

/// Shared export / import actions used by Settings and the app drawer.
abstract final class BackupActions {
  static Future<void> exportData(BuildContext context) async {
    final backup = sl<BackupService>();
    final result = await backup.exportToJson();
    if (!context.mounted) return;

    await result.when(
      success: (path) async {
        AppSnackBar.show(context, 'Backup saved');
        await Share.shareXFiles(
          [XFile(path)],
          text: 'Productivity Pro backup',
        );
      },
      failure: (failure) async {
        AppSnackBar.show(context, failure.message);
      },
    );
  }

  static Future<void> importData(BuildContext context) async {
    final picked = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['json'],
    );
    if (picked == null || picked.files.isEmpty) return;

    final path = picked.files.single.path;
    if (path == null) {
      if (context.mounted) {
        AppSnackBar.show(context, 'Could not read selected file');
      }
      return;
    }

    final result = await sl<BackupService>().importFromJson(path);
    if (!context.mounted) return;

    await result.when(
      success: (_) async {
        await AppDataReloader.reloadAll(context);
        if (context.mounted) {
          AppSnackBar.show(context, 'Backup restored');
        }
      },
      failure: (failure) async {
        AppSnackBar.show(context, failure.message);
      },
    );
  }

  static Future<void> restoreLatest(BuildContext context) async {
    final latest = await sl<BackupService>().latestBackup();
    if (!context.mounted) return;

    await latest.when(
      success: (path) async {
        if (path == null) {
          AppSnackBar.show(context, 'No local backups found');
          return;
        }
        final result = await sl<BackupService>().importFromJson(path);
        if (!context.mounted) return;
        await result.when(
          success: (_) async {
            await AppDataReloader.reloadAll(context);
            if (context.mounted) {
              AppSnackBar.show(context, 'Latest backup restored');
            }
          },
          failure: (failure) async {
            AppSnackBar.show(context, failure.message);
          },
        );
      },
      failure: (failure) async {
        AppSnackBar.show(context, failure.message);
      },
    );
  }

  static Future<void> autoBackupIfEnabled(BuildContext context) async {
    final result = await sl<BackupService>().exportToJson();
    if (!context.mounted) return;
    result.when(
      success: (path) {
        AppSnackBar.show(context, 'Local backup created');
        debugPrint('Auto backup: $path');
      },
      failure: (failure) {
        AppSnackBar.show(context, failure.message);
      },
    );
  }
}
