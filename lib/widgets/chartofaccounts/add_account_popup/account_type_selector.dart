import 'package:flutter/material.dart';
import 'package:supa_ledger/data/account_class.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/account_type_card.dart';

class AccountTypeSelector extends StatefulWidget {
  const AccountTypeSelector({super.key});

  @override
  State<AccountTypeSelector> createState() => _AccountTypeSelectorState();
}

class _AccountTypeSelectorState extends State<AccountTypeSelector> {
  AccountCategory? _selectedClass;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return Container(
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.category_outlined, color: theme.secondary, size: 20),
              const SizedBox(width: 10),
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
          const SizedBox(height: 10),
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
                isSelected: _selectedClass == item,
                onTap: () {
                  setState(() {
                    _selectedClass = item;
                  });
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
