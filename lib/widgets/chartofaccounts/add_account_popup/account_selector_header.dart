import 'package:flutter/material.dart';

class AccountSelectorHeader extends StatelessWidget {
  final String title;
  final Widget widget;
  final IconData? icon;

  const AccountSelectorHeader({
    super.key,
    required this.title,
    required this.widget,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return Row(
      children: [
        if (icon != null) ...[Icon(icon, color: theme.secondary, size: 20)],
        const SizedBox(width: 10),
        Text(
          title,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
        ),
        const Spacer(),
        widget,
      ],
    );
  }
}
