import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supa_ledger/core/database/tables/account_table.dart';
import 'package:supa_ledger/features/accounts/domain/ledger_account.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/add_account_form.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/charts_of_accounts.dart';
import 'package:supa_ledger/widgets/buttons.dart';
import 'package:supa_ledger/widgets/chartofaccounts/popup/custom_checkbox.dart';
import 'package:supa_ledger/widgets/toast.dart';

class PopupFooter extends StatelessWidget {
  const PopupFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Consumer2<AddAccountFormProvider, ChartsOfAccountsViewModel>(
      builder: (context, addAccountProvider, chartProvider, child) {
        LedgerAccount account = LedgerAccount(accountCode: addAccountProvider.accountCode, name: addAccountProvider.accountName, accountSubTypeId: addAccountProvider.accountSubtypeId, openingBalanceCents: addAccountProvider.openingBalanceCents, currentBalanceCents: addAccountProvider.openingBalanceCents, description: addAccountProvider.description, isActive: addAccountProvider.isActive, syncStatus: addAccountProvider.syncStatus, postingStatus: PostingStatus.posted);
        LedgerAccount draftAccount = LedgerAccount(accountCode: addAccountProvider.accountCode, name: addAccountProvider.accountName, accountSubTypeId: addAccountProvider.accountSubtypeId, openingBalanceCents: 0, currentBalanceCents: 0, description: addAccountProvider.description, isActive: addAccountProvider.isActive, syncStatus: addAccountProvider.syncStatus, postingStatus: PostingStatus.draft);
        return Container(
          color: theme.colorScheme.surface,
          padding: EdgeInsets.all(10),
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomCheckbox(label: "Create recurring auto-reversal entry"),
              Spacer(),
              CustomOutlinedButton(onPressed: () {
                if(addAccountProvider.accountName.isEmpty) {toast(context, isError: true, text: "An Account Type, Subtype and Name are required");return;}
                chartProvider.addAccount(draftAccount);
                if(chartProvider.errorMessage == null){
                  Navigator.pop(context);
                  addAccountProvider.resetForm();
                  toast(context, text: "Draft saved Successfully");
                } else {
                  toast(context, isError: true, text: chartProvider.errorMessage);
                }
              }, btnText: "Save as Draft"),
              SizedBox(width: 10),
              TextButton(
                onPressed: () {
                  addAccountProvider.resetForm();
                  Navigator.pop(context);
                },
                child: Text("Cancel"),
              ),
              SizedBox(width: 10),
              CustomElevatedButton(
                onPressed: () {
                  chartProvider.addAccount(account);
                  if (chartProvider.errorMessage == null) {
                    Navigator.pop(context);
                    addAccountProvider.resetForm();
                    toast(context, isError: false, text: "Account created successfully");
                  } else {
                    toast(context, isError: true, text: chartProvider.errorMessage!);
                  }
                },
                btnText: "Post and Lock to General Ledger (Ctrl + Enter)",
                icon: Icons.lock_outline,
              ),
            ],
          ),
        );
      },
    );
  }
}
