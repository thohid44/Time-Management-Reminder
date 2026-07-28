import 'package:flutter/material.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/utils/responsive_helper.dart';

class ModernAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ModernAppBar({
    super.key,
    required this.title,
    this.actions,
    this.leading,
    this.showGradient = false,
    this.bottom,
  });

  final String title;
  final List<Widget>? actions;
  final Widget? leading;
  final bool showGradient;
  final PreferredSizeWidget? bottom;

  @override
  Size get preferredSize => Size.fromHeight(
        kToolbarHeight + (bottom?.preferredSize.height ?? 0),
      );

  @override
  Widget build(BuildContext context) {
    Widget? wrappedLeading = leading;
    if (leading is IconButton) {
      final button = leading! as IconButton;
      wrappedLeading = IconButton(
        icon: button.icon,
        onPressed: button.onPressed,
        tooltip: button.tooltip,
        constraints: const BoxConstraints(
          minWidth: ResponsiveHelper.minTouchTarget,
          minHeight: ResponsiveHelper.minTouchTarget,
        ),
      );
    }

    return AppBar(
      leading: wrappedLeading,
      title: Text(title),
      actions: actions,
      bottom: bottom,
      flexibleSpace: showGradient
          ? const DecoratedBox(
              decoration: BoxDecoration(gradient: AppColors.headerGradient),
            )
          : null,
    );
  }
}
