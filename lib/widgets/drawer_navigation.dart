import 'package:flutter/material.dart';
import 'package:supa_ledger/core/models/nav_item.dart';

class DrawerNavigation extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTap;

  const DrawerNavigation({
    super.key,
    required this.selectedIndex,
    required this.onItemTap,
  });

  @override
  Widget build(BuildContext context) {
    final List<NavItem> items = [
      NavItem(icon: Icons.dashboard_outlined, label: "Dashboard"),
      NavItem(icon: Icons.account_tree_outlined, label: "Chart of Accounts"),
      NavItem(icon: Icons.menu_book_outlined, label: "General Journal"),
      NavItem(icon: Icons.analytics_outlined, label: "Financial Reports"),
      NavItem(icon: Icons.swap_horiz_outlined, label: "Integrations & M-Pesa"),
      NavItem(icon: Icons.settings_outlined, label: "Settings"),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: List.generate(items.length, (index) {
        final item = items[index];
        final isSelected = index == selectedIndex;

        return GestureDetector(
          onTap: () => onItemTap(index),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Container(
              decoration: BoxDecoration(
                color: isSelected ? Theme.of(context).colorScheme.surface : Colors.transparent,
              ),
              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(
                    item.icon,
                    size: 30,
                    color: isSelected ? Colors.green : Colors.black,
                  ),
                  SizedBox(width: 20),
                  Text(
                    item.label,
                    style: TextStyle(
                      fontSize: Theme.of(context).textTheme.bodyMedium?.fontSize,
                      color: isSelected ? Colors.green : Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
