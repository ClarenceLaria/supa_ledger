import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/add_account_form.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/rich_text_widget.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/specifications_textfield.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/suffix_text_container.dart';

class LedgerAccountCodeWidget extends StatelessWidget {
  const LedgerAccountCodeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Consumer<AddAccountFormProvider>(
      builder: (context, provider, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SpecificationsTextfield(
              isRequired: true,
              hintText: provider.accountCode.toString(),
              labelText: "Account Code",
              fieldHeight: 40,
              suffix: SuffixTextContainer(
                bgColor: colors.surface,
                textColor: colors.secondary,
                text: "Auto",
              ),
            ),
            const SizedBox(height: 4),
            RichTextWidget(
              boldText: provider.accountCode.toString(),
              text: " Suggested next available: ",
              icon: Icons.bolt,
              color: colors.secondary,
            ),
          ],
        );
      }
    );
  }
}
