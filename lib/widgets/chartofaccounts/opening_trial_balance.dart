import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/charts_of_accounts.dart';
import 'package:supa_ledger/widgets/chartofaccounts/accounting_equation_validator.dart';
import 'package:supa_ledger/widgets/chartofaccounts/trial_balance_card.dart';
import 'package:supa_ledger/widgets/chartofaccounts/trial_balance_variance_card.dart';
import 'package:supa_ledger/widgets/error_message.dart';

class OpeningTrialBalance extends StatelessWidget {
  const OpeningTrialBalance({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ChartsOfAccountsViewModel>(
      builder: (context, provider, child) {
        final summary = provider.trialBalance;
        if (provider.isTrialBalanceLoading) {
          return const CircularProgressIndicator();
        }

        if(provider.trialBalanceError != null){
          return ErrorMessage(message: provider.trialBalanceError!, onRetry: provider.startTrialBalance,);
        }
        if(summary == null) {
          return ErrorMessage(message: 'No trial balance data available', onRetry: provider.startTrialBalance,);
        }
        return Skeletonizer(
          effect: ShimmerEffect(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            duration: const Duration(seconds: 1)
          ),
          enabled: provider.isTrialBalanceLoading,
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              color: Colors.white,
            ),
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
            height: MediaQuery.sizeOf(context).height * 0.25,
            child: Row(
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 10,
              children: [
                TrialBalanceCard(title: "TOTAL DEBIT (DR)", amount: summary.openingDebitBalance.toDouble(), totalAccounts: summary.debitAccountCount, dollarAmount: summary.openingDebitBalance.toStringAsFixed(2), dollarRate: "129",),
                TrialBalanceCard(title: "TOTAL CREDIT (DR)", amount: summary.openingCreditBalance.toDouble(), totalAccounts: summary.creditAccountCount, dollarAmount: summary.openingCreditBalance.toStringAsFixed(2), dollarRate: "129",),
                TrialBalanceVarianceCard(title: "TOTAL DEBIT (DR)", debitAmount: summary.openingDebitBalance, creditAmount: summary.openingCreditBalance),
                AccountingEquationValidator(),
              ],
            ),
          ),
        );
      }
    );
  }
}
