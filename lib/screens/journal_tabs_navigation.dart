import 'package:flutter/material.dart';
import 'package:supa_ledger/core/models/nav_item.dart';

class JournalTabsNavigation extends StatelessWidget {
  final Function(int) onItemTap;
  final int activeTab;

  const JournalTabsNavigation({
    super.key,
    required this.onItemTap,
    required this.activeTab,
  });

  @override
  Widget build(BuildContext context) {
    final List<NavItem> tabs = [
      NavItem(icon: Icons.edit_document, label: "Direct Manual Entry"),
      NavItem(
        icon: Icons.picture_as_pdf_outlined,
        label: "Safaricom M-PESA PDF Import & Decryption",
      ),
      NavItem(
        icon: Icons.swap_horiz_outlined,
        label: "Daraja Live API Ingestion Log",
      ),
    ];

    final theme = Theme.of(context);

    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        spacing: 20,
        children: List.generate(tabs.length, (index) {
          final item = tabs[index];
          final isActive = activeTab == index;

          return GestureDetector(
            onTap: () => onItemTap(index),
            child: Container(
              decoration: BoxDecoration(
                border: isActive
                    ? Border(
                        bottom: BorderSide(
                          color: theme.colorScheme.secondary,
                          width: 1.5,
                        ),
                      )
                    : null,
              ),
              padding: EdgeInsets.all(4),
              child: Row(
                children: [
                  Icon(
                    item.icon,
                    size: 20,
                    color: isActive
                        ? theme.colorScheme.secondary
                        : Colors.black,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    item.label,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: isActive
                          ? theme.colorScheme.secondary
                          : Colors.black,
                    ),
                  ),
                  const SizedBox(width: 10),
                  if (isActive)
                    SizedBox(
                      height: 22,
                      child: Chip(
                        labelPadding: EdgeInsets.only(bottom: 3.0, left: 4, right: 4), 
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        padding: EdgeInsets.only(bottom: 3, left: 2, right: 2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(25),
                        ),
                        side: BorderSide(width: 0, color: Colors.transparent),
                        backgroundColor: theme.colorScheme.secondary,
                        label: Text(
                          "Active",
                          style: TextStyle(fontSize: 10, color: Colors.white),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
