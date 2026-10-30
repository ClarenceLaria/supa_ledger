import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/add_account_form.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/rich_text_widget.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/specifications_textfield.dart';

class LedgerAccountTitle extends StatelessWidget {
  const LedgerAccountTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AddAccountFormProvider>(
      builder: (context, provider, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SpecificationsTextfield(
              isRequired: true,
              hintText: "Petty Cash Office Safe",
              labelText: "Account Name/ Title",
              fieldHeight: 40,
              onChange: provider.setAccountName,
            ),
            const SizedBox(height: 4),
            RichTextWidget(
              text: "Recommended: Clear location or functional identifier for reconciliation.",
            ),
          ],
        );
      }
    );
  }
}
