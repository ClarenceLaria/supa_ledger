import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/account_specifications.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/account_type_selector.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/account_sub_type_selector.dart';

class AccountForm extends StatelessWidget {
  const AccountForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      AccountTypeSelector(),
      const SizedBox(height: 20),
      AccountSubTypeSelector(),
      const SizedBox(height: 20),
      AccountSpecifications(),
    ],);
  }
}