import 'package:flutter/material.dart';

class TableCheckbox extends StatelessWidget {
  final bool isChecked;

  const TableCheckbox({
    super.key,
    required this.isChecked,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return Checkbox(
      activeColor: theme.secondary,
      value: isChecked, 
      onChanged: (bool? value){},
    );
  }
}