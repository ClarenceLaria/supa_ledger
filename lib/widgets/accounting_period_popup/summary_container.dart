import 'package:flutter/material.dart';

class SummaryContainer extends StatelessWidget {
  final String title;
  final String subTitle;
  final String description;
  final IconData? icon;
  final Color? iconColor;
  
  const SummaryContainer({
    super.key,
    required this.title,
    required this.subTitle,
    this.description = '',
    this.icon,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final useColor = iconColor ??Colors.grey.shade700;
    return SizedBox(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: theme.textTheme.labelLarge?.copyWith(color: Colors.grey.shade700, fontWeight: FontWeight.bold),),
          const SizedBox(height: 5,),
          Wrap(
            children: [
              if(icon != null) ...[ Icon(icon, color: useColor, size: 18,), const SizedBox(width: 5,), ],
              Text(subTitle, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
            ]
          ),
          const SizedBox(height: 5,),
          Text(description, style: theme.textTheme.bodySmall?.copyWith(color: useColor)),
        ],
      ),
    );
  }
}