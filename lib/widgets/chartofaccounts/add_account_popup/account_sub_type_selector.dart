import 'package:flutter/material.dart';
import 'package:supa_ledger/data/account_class.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/account_selector_header.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/account_sub_type_card.dart';

class AccountSubTypeSelector extends StatefulWidget {
  const AccountSubTypeSelector({super.key});

  @override
  State<AccountSubTypeSelector> createState() => _AccountSubTypeSelectorState();
}

class _AccountSubTypeSelectorState extends State<AccountSubTypeSelector> {
  int? _isSelectedIndex;
  @override
  Widget build(BuildContext context) {
    final subTypes = accountCategories
        .expand((category) => category.subTypes)
        .toList();
    final colors = Theme.of(context).colorScheme;
    return Card(
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(2),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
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
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: subTypes.take(2).length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisExtent: 120,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemBuilder: (BuildContext context, index) {
                final item = subTypes.take(2).toList()[index];
                return AccountSubTypeCard(
                  codeRange: item.codeRange,
                  subType: item.name,
                  examples: item.examples,
                  isSelected: _isSelectedIndex == index,
                  onTap: () {
                    setState(() {
                      _isSelectedIndex = index;
                    });
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
