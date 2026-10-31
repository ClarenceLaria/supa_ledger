import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/add_account_form.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/account_specifications.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/account_type_selector.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/account_sub_type_selector.dart';

class AccountForm extends StatelessWidget {
  const AccountForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AddAccountFormProvider>(
      builder: (context, form, child) {
    print('Account Type: ${form.accountTypeId}'
    'Account Subtype: ${form.accountSubtypeId}'
    'Acount Name: ${form.accountName}'
    'Acount Desc: ${form.description}'
    'Acount Opening: ${form.openingBalanceCents}'
    'Acount Activity: ${form.isActive}');

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AccountTypeSelector(),
            const SizedBox(height: 20,),
            if (form.currentStep >= 1 )
            const AccountSubTypeSelector(),
            const SizedBox(height: 20,),
            if (form.currentStep == 2)
            const AccountSpecifications(),
          ],
        );
      },
    );
  }
}
