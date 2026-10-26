import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/charts_of_accounts.dart';
import 'package:supa_ledger/widgets/chartofaccounts/account_card.dart';
import 'package:supa_ledger/widgets/chartofaccounts/chartofaccounts_header.dart';
import 'package:supa_ledger/widgets/chartofaccounts/opening_trial_balance.dart';
import 'package:supa_ledger/widgets/chartofaccounts/screen_footer.dart';
import 'package:supa_ledger/widgets/error_message.dart';
import 'package:collection/collection.dart';

class ChartsOfAccounts extends StatelessWidget {
  const ChartsOfAccounts({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Consumer<ChartsOfAccountsViewModel>(
      builder: (context, viewModel, _) {
        print(viewModel.errorMessage);
        return SingleChildScrollView(
          child: Container(
            color: colors.surface,
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              spacing: 20,
              children: [
                ChartofaccountsHeader(),
                OpeningTrialBalance(),

                if (viewModel.isLoading)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: CircularProgressIndicator(),
                    ),
                  )
                else if (viewModel.errorMessage != null)
                  ErrorMessage(
                    message: viewModel.errorMessage!,
                    onRetry: viewModel.start,
                  )
                else if (viewModel.accountTypesData.isEmpty)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Text(
                        "No accounts found. Add an account to get started",
                      ),
                    ),
                  )
                else
                  ...viewModel.accountTypesData.mapIndexed(
                    (index, accountType) => AccountCard(accountType: accountType,accountNumber: index+1,),
                  ),
                ScreenFooter(),
              ],
            ),
          ),
        );
      },
    );
  }
}
