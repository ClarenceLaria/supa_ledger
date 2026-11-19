import 'package:flutter/material.dart';

class TableCheckbox extends StatelessWidget {
  final bool value;
  final Function(bool?)? onChanged;

  const TableCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return Checkbox(
      activeColor: theme.secondary,
      value: value, 
      onChanged: onChanged,
    );
  }
}