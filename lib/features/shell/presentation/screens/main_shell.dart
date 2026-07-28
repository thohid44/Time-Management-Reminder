import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:note_alarm_app/core/constants/app_colors.dart';
import 'package:note_alarm_app/core/constants/app_strings.dart';
import 'package:note_alarm_app/core/utils/responsive_helper.dart';
import 'package:note_alarm_app/features/shell/presentation/widgets/app_drawer.dart';

class MainShell extends StatelessWidget {
  const MainShell({
    super.key,
    required this.navigationShell,
  });

  final StatefulNavigationShell navigationShell;

  static const _destinations = [
    _NavItem(
      label: AppStrings.home,
      icon: Icons.home_outlined,
      selectedIcon: Icons.home_rounded,
    ),
    _NavItem(
      label: AppStrings.notes,
      icon: Icons.note_outlined,
      selectedIcon: Icons.note_rounded,
    ),
    _NavItem(
      label: AppStrings.reminder,
      icon: Icons.notifications_outlined,
      selectedIcon: Icons.notifications_rounded,
    ),
    _NavItem(
      label: AppStrings.calendar,
      icon: Icons.calendar_month_outlined,
      selectedIcon: Icons.calendar_month_rounded,
    ),
    _NavItem(
      label: AppStrings.settings,
      icon: Icons.settings_outlined,
      selectedIcon: Icons.settings_rounded,
    ),
  ];

  void _onDestinationSelected(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = ResponsiveHelper.isTablet(context);
    final currentIndex = navigationShell.currentIndex;

    return Scaffold(
      drawer: const AppDrawer(),
      body: Row(
        children: [
          if (isTablet)
            NavigationRail(
              selectedIndex: currentIndex,
              onDestinationSelected: _onDestinationSelected,
              labelType: NavigationRailLabelType.all,
              destinations: _destinations
                  .map(
                    (item) => NavigationRailDestination(
                      icon: AnimatedNavIcon(
                        icon: item.icon,
                        selectedIcon: item.selectedIcon,
                        isSelected: false,
                      ),
                      selectedIcon: AnimatedNavIcon(
                        icon: item.icon,
                        selectedIcon: item.selectedIcon,
                        isSelected: true,
                      ),
                      label: Text(item.label),
                    ),
                  )
                  .toList(),
            ),
          Expanded(
            child: navigationShell,
          ),
        ],
      ),
      bottomNavigationBar: isTablet
          ? null
          : NavigationBar(
              selectedIndex: currentIndex,
              onDestinationSelected: _onDestinationSelected,
              destinations: List.generate(_destinations.length, (index) {
                final item = _destinations[index];
                return NavigationDestination(
                  icon: AnimatedNavIcon(
                    icon: item.icon,
                    selectedIcon: item.selectedIcon,
                    isSelected: false,
                  ),
                  selectedIcon: AnimatedNavIcon(
                    icon: item.icon,
                    selectedIcon: item.selectedIcon,
                    isSelected: true,
                  ),
                  label: item.label,
                );
              }),
            ),
    );
  }
}

class AnimatedNavIcon extends StatelessWidget {
  const AnimatedNavIcon({
    super.key,
    required this.icon,
    required this.selectedIcon,
    required this.isSelected,
  });

  final IconData icon;
  final IconData selectedIcon;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: isSelected ? 1.1 : 1,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOutBack,
      child: Icon(
        isSelected ? selectedIcon : icon,
        color: isSelected ? AppColors.primary : null,
      ),
    );
  }
}

class _NavItem {
  const _NavItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}
