import 'package:flutter/material.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';

abstract final class AppSnackBar {
  static void show(
    BuildContext context,
    String message, {
    bool isError = false,
    bool isSuccess = false,
    Duration duration = const Duration(seconds: 3),
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration,
        backgroundColor: isError
            ? AppColors.error
            : isSuccess
                ? AppColors.success
                : colorScheme.inverseSurface,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
