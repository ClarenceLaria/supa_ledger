import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/add_account_form.dart';
import 'package:supa_ledger/widgets/buttons.dart';
import 'package:supa_ledger/widgets/chartofaccounts/popup/custom_checkbox.dart';

class PopupFooter extends StatelessWidget {
  const PopupFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Consumer<AddAccountFormProvider>(
      builder: (context, provider, child) {
        return Container(
          color: theme.colorScheme.surface,
          padding: EdgeInsets.all(10),
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomCheckbox(label: "Create recurring auto-reversal entry"),
              Spacer(),
              CustomOutlinedButton(onPressed: (){},btnText: "Save as Draft",),
              SizedBox(width: 10),
              TextButton(onPressed: provider.resetForm,child: Text("Cancel"),),
              SizedBox(width: 10),
              CustomElevatedButton(onPressed: () {
                provider.submit(context);
              },
              btnText: "Post and Lock to General Ledger (Ctrl + Enter)", icon: Icons.lock_outline),
            ],
          ),
        );
      }
    );
  }
}
