import 'package:flutter/material.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/utils/responsive_helper.dart';
import 'package:note_alarm_app/core/widgets/constrained_content.dart';

class ShellTabScaffold extends StatelessWidget {
  const ShellTabScaffold({
    super.key,
    required this.title,
    required this.body,
    this.actions,
    this.constrainBody = true,
  });

  final String title;
  final Widget body;
  final List<Widget>? actions;
  final bool constrainBody;

  @override
  Widget build(BuildContext context) {
    final wrappedBody = constrainBody
        ? ConstrainedContent(child: body)
        : body;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: AppColors.headerGradient,
          ),
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                4,
                ResponsiveHelper.isCompactHeight(context) ? 4 : 8,
                8,
                ResponsiveHelper.isCompactHeight(context) ? 8 : 12,
              ),
              child: Row(
                children: [
                  Semantics(
                    label: 'Open menu',
                    button: true,
                    child: IconButton(
                      icon: const Icon(Icons.menu_rounded),
                      constraints: const BoxConstraints(
                        minWidth: ResponsiveHelper.minTouchTarget,
                        minHeight: ResponsiveHelper.minTouchTarget,
                      ),
                      onPressed: () => Scaffold.of(context).openDrawer(),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                            fontSize: ResponsiveHelper.isCompactHeight(context)
                                ? 18
                                : null,
                          ),
                    ),
                  ),
                  if (actions != null) ...actions!,
                ],
              ),
            ),
          ),
        ),
        Expanded(child: wrappedBody),
      ],
    );
  }
}
