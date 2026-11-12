import 'package:flutter/material.dart';

class MetricIndicator extends StatelessWidget {
  final String label;
  final String? value;
  final Color? valueColor;
  final IconData? icon;
  final Color? iconColor;

  const MetricIndicator({
    super.key,
    required this.label,
    this.icon,
    this.iconColor,
    this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Icon(
            icon,
            size: 11,
            color: iconColor,
          ),
          const SizedBox(width: 5),
        ],

        Text(
          '$label ',
          style: theme.textTheme.bodySmall?.copyWith(
            fontSize: 10,
          ),
        ),

        if (value != null)
          Text(
            value!,
            style: theme.textTheme.bodySmall?.copyWith(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: valueColor,
            ),
          ),
      ],
    );
  }
}