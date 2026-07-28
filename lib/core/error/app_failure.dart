/// Base failure type for typed error handling across the app.
sealed class AppFailure {
  const AppFailure({
    required this.message,
    this.cause,
  });

  final String message;
  final Object? cause;

  @override
  String toString() => '$runtimeType: $message';
}

final class DatabaseFailure extends AppFailure {
  const DatabaseFailure({
    required super.message,
    super.cause,
  });
}

final class PermissionFailure extends AppFailure {
  const PermissionFailure({
    required super.message,
    super.cause,
    this.permissionName,
  });

  final String? permissionName;
}

final class AttachmentFailure extends AppFailure {
  const AttachmentFailure({
    required super.message,
    super.cause,
  });
}

final class NotificationFailure extends AppFailure {
  const NotificationFailure({
    required super.message,
    super.cause,
  });
}

final class StorageFailure extends AppFailure {
  const StorageFailure({
    required super.message,
    super.cause,
  });
}

final class UnexpectedFailure extends AppFailure {
  const UnexpectedFailure({
    required super.message,
    super.cause,
  });
}
