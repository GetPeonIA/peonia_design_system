import 'package:flutter/material.dart';

/// A destination for [PeoniaBottomNav].
class PeoniaBottomNavItem {
  const PeoniaBottomNavItem({
    required this.icon,
    required this.label,
    this.selectedIcon,
  });

  /// Icon when unselected.
  final IconData icon;

  /// Icon when selected. Falls back to [icon].
  final IconData? selectedIcon;

  /// Destination label.
  final String label;
}

/// Bottom navigation bar for the Peonia design system.
///
/// Thin wrapper over Material 3 [NavigationBar] so the app keeps routing
/// logic out of the design system.
class PeoniaBottomNav extends StatelessWidget {
  const PeoniaBottomNav({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onSelected,
  });

  /// Destinations to display.
  final List<PeoniaBottomNavItem> items;

  /// Index of the selected destination.
  final int currentIndex;

  /// Called with the tapped destination index.
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: onSelected,
      destinations: [
        for (final item in items)
          NavigationDestination(
            icon: Icon(item.icon),
            selectedIcon: Icon(item.selectedIcon ?? item.icon),
            label: item.label,
          ),
      ],
    );
  }
}
