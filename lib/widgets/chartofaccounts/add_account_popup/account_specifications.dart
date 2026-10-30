import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/add_account_form.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/account_selector_header.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/ledger_account_code_widget.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/ledger_account_title.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/normal_indicator.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/opening_balance_widget.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/specifications_textfield.dart';

class AccountSpecifications extends StatelessWidget {
  const AccountSpecifications({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final provider = context.watch<AddAccountFormProvider>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AccountSelectorHeader(
          title: "Account Specification & Ledger Rules",
          widget: Text(
            "Step 3 of 3",
            style: TextStyle(
              color: colors.secondary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const Divider(thickness: 0.25, color: Colors.grey),
        const SizedBox(height: 6),

        // Account Code and Account Name
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 1, child: LedgerAccountCodeWidget()),
            const SizedBox(width: 12),
            Expanded(flex: 3, child: LedgerAccountTitle()),
          ],
        ),

        const SizedBox(height: 16),

        // Description
        SpecificationsTextfield(
          hintText: "Fund to run daily operations",
          labelText: "Description/ Purpose",
          fieldHeight: 30,
          onChange: provider.setDescription,
        ),
        const SizedBox(height: 16),

        // Normal Balance and Opening Balance
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 1, child: NormalIndicator()),
            const SizedBox(width: 12),
            Expanded(flex: 3, child: OpeningBalanceWidget()),
          ],
        ),
      ],
    );
  }
}
