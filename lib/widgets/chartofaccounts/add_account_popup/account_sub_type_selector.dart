import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/account_selector_header.dart';

class AccountSubTypeSelector extends StatelessWidget {
  const AccountSubTypeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
        child: Column(
          children: [
            AccountSelectorHeader(
              icon: Icons.account_tree,
              title: "Sub-Type Selector (Dependent Level 2)",
              widget: TextButton(
                onPressed: () {},
                child: Text(
                  "+ Create New Sub-type",
                  style: TextStyle(color: colors.secondary),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
