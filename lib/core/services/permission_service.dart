import 'package:note_alarm_app/core/error/app_failure.dart';
import 'package:note_alarm_app/core/error/result.dart';
import 'package:permission_handler/permission_handler.dart';

enum AppPermission {
  notification,
  storage,
  photos,
  camera,
  microphone,
}

/// Requests and reports platform permissions. UI must not call permission_handler directly.
class PermissionService {
  Permission _map(AppPermission permission) {
    return switch (permission) {
      AppPermission.notification => Permission.notification,
      AppPermission.storage => Permission.storage,
      AppPermission.photos => Permission.photos,
      AppPermission.camera => Permission.camera,
      AppPermission.microphone => Permission.microphone,
    };
  }

  Future<bool> isGranted(AppPermission permission) async {
    final status = await _map(permission).status;
    return status.isGranted || status.isLimited;
  }

  Future<Result<bool>> request(AppPermission permission) async {
    try {
      final status = await _map(permission).request();
      if (status.isGranted || status.isLimited) {
        return const Success(true);
      }
      if (status.isPermanentlyDenied) {
        return Failure(
          PermissionFailure(
            message:
                'Permission permanently denied. Open app settings to enable it.',
            permissionName: permission.name,
          ),
        );
      }
      return Failure(
        PermissionFailure(
          message: 'Permission denied',
          permissionName: permission.name,
        ),
      );
    } catch (e) {
      return Failure(
        PermissionFailure(
          message: 'Failed to request permission',
          permissionName: permission.name,
          cause: e,
        ),
      );
    }
  }

  Future<Result<Map<AppPermission, bool>>> requestMultiple(
    List<AppPermission> permissions,
  ) async {
    try {
      final results = <AppPermission, bool>{};
      for (final permission in permissions) {
        final result = await request(permission);
        results[permission] = result.when(
          success: (granted) => granted,
          failure: (_) => false,
        );
      }
      return Success(results);
    } catch (e) {
      return Failure(
        PermissionFailure(
          message: 'Failed to request permissions',
          cause: e,
        ),
      );
    }
  }

  Future<bool> openSettings() => openAppSettings();
}
