import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/add_account_form.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/rich_text_widget.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/specifications_textfield.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/suffix_text_container.dart';

class NormalIndicator extends StatelessWidget {
  const NormalIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    const onSurfaceColor = Color.fromARGB(255, 248, 249, 255);
    
    return Consumer<AddAccountFormProvider>(
      builder: (context, provider, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SpecificationsTextfield(
              isRequired: true,
              hintText: provider.selectedSubtypeNormal!,
              labelText: "Normal Balance",
              fieldHeight: 30,
              color: colors.surface,
              icon: const Icon(Icons.lock_outline, size: 14),
              prefix: Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: Text(
                  "⬤",
                  style: TextStyle(fontSize: 16, color: colors.secondary),
                ),
              ),
              suffix: SuffixTextContainer(
                bgColor: onSurfaceColor,
                textColor: colors.secondary,
                text: "LOCKED",
              ),
            ),
            const SizedBox(height: 4),
            RichTextWidget(text: "Increases via Debit vouchers"),
          ],
        );
      }
    );
  }
}
