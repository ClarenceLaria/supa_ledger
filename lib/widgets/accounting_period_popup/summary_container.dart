import 'package:flutter/material.dart';

class SummaryContainer extends StatelessWidget {
  final String title;
  final String subTitle;
  final String? description;
  final IconData? icon;
  final Color? iconColor;
  
  const SummaryContainer({
    super.key,
    required this.title,
    required this.subTitle,
    this.description,
    this.icon,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final useColor = iconColor ??Colors.grey.shade700;
    return SizedBox(
      child: Column(
        children: [
          Text(title, style: theme.textTheme.labelLarge?.copyWith(color: Colors.grey.shade700),),
          const SizedBox(height: 20,),
          Wrap(
            children: [
              if(icon != null) ...[ Icon(icon, color: useColor,), const SizedBox(width: 10,), ],
              Text(subTitle, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500)),
            ]
          ),
          const SizedBox(height: 20,),
          Text(description!, style: theme.textTheme.bodySmall?.copyWith(color: useColor)),
        ],
      ),
    );
  }
}