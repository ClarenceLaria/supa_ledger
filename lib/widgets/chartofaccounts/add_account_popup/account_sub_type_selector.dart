import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/add_account_form.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/charts_of_accounts.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/account_selector_header.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/account_sub_type_card.dart';

class AccountSubTypeSelector extends StatelessWidget {
  const AccountSubTypeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Consumer2<AddAccountFormProvider, ChartsOfAccountsViewModel>(
      builder: (context, formProvider, chartProvider, child) {
        final selectedType = chartProvider.accountTypesData.where((type) =>
          type.id == formProvider.accountTypeId).firstOrNull;
        
        final subtypes = selectedType?.accountSubtypes;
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
                  itemCount: subtypes?.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisExtent: 120,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  itemBuilder: (BuildContext context, index) {
                    final item = subtypes![index];
                    final codeRange = '${item.codeStart} - ${item.codeEnd}';
                    return AccountSubTypeCard(
                      codeRange: codeRange,
                      subTypeName: item.name,
                      description: item.description!,
                      isSelected: formProvider.accountSubtypeId == item.id,
                      onTap: () {
                        formProvider.setAccountSubtype(item.id);
                        formProvider.setAccountCode(item.id);
                        formProvider.goToStep(2);
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        );
      }
    );
  }
}
