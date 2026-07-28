import 'package:flutter/material.dart';
import 'package:note_alarm_app/core/constants/app_breakpoints.dart';
import 'package:note_alarm_app/core/constants/app_spacing.dart';

abstract final class ResponsiveHelper {
  static double screenWidth(BuildContext context) {
    return MediaQuery.sizeOf(context).width;
  }

  static bool isTablet(BuildContext context) {
    return screenWidth(context) >= AppBreakpoints.tablet;
  }

  static bool isDesktop(BuildContext context) {
    return screenWidth(context) >= AppBreakpoints.desktop;
  }

  static bool isCompactHeight(BuildContext context) {
    return MediaQuery.sizeOf(context).height < 640;
  }

  /// Minimum interactive size for accessibility (Material guideline).
  static const double minTouchTarget = 48;

  static EdgeInsets contentPadding(BuildContext context) {
    final width = screenWidth(context);
    final isCompact = isCompactHeight(context);

    if (width >= AppBreakpoints.desktop) {
      return EdgeInsets.symmetric(
        horizontal: AppSpacing.xxl,
        vertical: isCompact ? AppSpacing.md : AppSpacing.lg,
      );
    }
    if (width >= AppBreakpoints.tablet) {
      return EdgeInsets.symmetric(
        horizontal: AppSpacing.xl,
        vertical: isCompact ? AppSpacing.md : AppSpacing.lg,
      );
    }
    return EdgeInsets.fromLTRB(
      AppSpacing.lg,
      isCompact ? AppSpacing.md : AppSpacing.lg,
      AppSpacing.lg,
      isCompact ? AppSpacing.md : AppSpacing.lg,
    );
  }

  static double contentMaxWidth(BuildContext context) {
    return isTablet(context) ? AppBreakpoints.maxContentWidth : double.infinity;
  }

  static int gridCrossAxisCount(BuildContext context, {int phone = 1}) {
    if (isDesktop(context)) return phone + 2;
    if (isTablet(context)) return phone + 1;
    return phone;
  }
}
