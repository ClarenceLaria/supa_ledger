import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/chartofaccounts/popup/custom_checkbox.dart';

class PopupFooter extends StatelessWidget {
  const PopupFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      color: theme.colorScheme.surface,
      padding: EdgeInsets.all(10),
      height: 60,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomCheckbox(label: "Create recurring auto-reversal entry"),
        ],
      ),
    );
  }
}
