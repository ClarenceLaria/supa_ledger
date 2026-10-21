import 'package:flutter/material.dart';
import 'package:supa_ledger/data/account_class.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/account_type_card.dart';

class AccountTypeSelector extends StatelessWidget {
  const AccountTypeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return Container(
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.category_outlined, color: theme.secondary, size: 20),
              Text(
                "Account Type (Level 1 Main Category)",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
              ),
              const Spacer(),
              Text(
                "Auto-locks Normal balance",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
              ),
            ],
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              mainAxisExtent: 100,
            ),
            itemCount: accountCategories.length,
            itemBuilder: (BuildContext context, index) {
              final item = accountCategories[index];
              return AccountTypeCard(
                codeRange: item.codeRange,
                accountClass: item.name,
                examples: item.examples,
                normal: item.normalBalance,
              );
            },
          ),
        ],
      ),
    );
  }
}
