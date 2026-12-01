import 'package:flutter/material.dart';

class AccountingPeriodTabs extends StatelessWidget {
  final List<AccountingTabItem> items;
  final int selectedIndex;
  final Function(int) onTap;

  const AccountingPeriodTabs({
    super.key,
    required this.selectedIndex,
    required this.items,
    required this.onTap,
  });


  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: List.generate(items.length,((index) {
        final item = items[index];
        final isSelected = index == selectedIndex;
        return GestureDetector(
          onTap: onTap(index),
          child: Container(
            width: 215,
            decoration: BoxDecoration(
              border: Border.all(width: isSelected ? 2 : 1,color: isSelected ? theme.colorScheme.secondary : Colors.grey, ),
              borderRadius: BorderRadius.circular(2),
              color: Colors.white,
            ),
            padding: EdgeInsets.all(10),
            child: Row(
              children: [
                SizedBox(
                  height: 40,
                  width: 40,
                  child: Center(
                    child: Icon(
                      item.icon,
                      size: 22,
                      color: Colors.black54,
                    ),
                  ),
                ),
                const SizedBox(width: 10,),
                Text(item.title, style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700),),
              ],
            ),
          ),
        );
      }
      ),
      ),
    );
  }
}

class AccountingTabItem{
  AccountingTabItem({required this.icon, required this.title,});

  final String title;
  final IconData icon;
}