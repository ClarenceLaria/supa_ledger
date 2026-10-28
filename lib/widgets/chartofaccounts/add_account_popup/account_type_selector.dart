import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/add_account_form.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/charts_of_accounts.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/account_selector_header.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/account_type_card.dart';

class AccountTypeSelector extends StatelessWidget {
  const AccountTypeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ChartsOfAccountsViewModel>(
      builder: (context, provider, child) {
        return Column(
          children: [
            AccountSelectorHeader(
              title: "Account Type (Level 1 Main Category)",
              widget: Text(
                "Auto-locks Normal balance",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
              ),
              icon: Icons.category_outlined,
            ),
            const SizedBox(height: 10),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                mainAxisExtent: 110,
              ),
              itemCount: provider.accountTypesData.length,
              itemBuilder: (BuildContext context, index) {
                final item = provider.accountTypesData[index];
                final codeRange = '${item.codeStart} - ${item.codeStart}';
                return Consumer<AddAccountFormProvider>(
                  builder: (context, formProvider, child) {
                    return AccountTypeCard(
                      codeRange: codeRange,
                      accountType: item.name,
                      description: item.description!,
                      normal: item.normalBalance,
                      isSelected: formProvider.accountTypeId == item.id,
                      onTap: () {
                        formProvider.setAccountType(item.id);
                        formProvider.goToStep(1); 
                      }
                    );
                  }
                );
              },
            ),
          ],
        );
      },
    );
  }
}
