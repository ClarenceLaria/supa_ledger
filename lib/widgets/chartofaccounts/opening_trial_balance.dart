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
        final isLoading = provider.isTrialBalanceLoading;
        final iseqtnLoading = provider.isTrialBalanceLoading;

        if (provider.trialBalanceError != null) {
          return ErrorMessage(
            message: provider.trialBalanceError!,
            onRetry: provider.startTrialBalance,
          );
        }

        if (summary == null && !isLoading && !iseqtnLoading) {
          return ErrorMessage(
            message: 'No trial balance data available',
            onRetry: provider.startTrialBalance,
          );
        }

        return Skeletonizer(
          enabled: isLoading,
          effect: ShimmerEffect(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            duration: const Duration(seconds: 1),
          ),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              color: Colors.white,
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 20,
            ),
            height: MediaQuery.sizeOf(context).height * 0.25,
            child: Row(
              spacing: 10,
              children: [
                TrialBalanceCard(
                  title: 'TOTAL DEBIT (DR)',
                  amount: summary?.openingDebitBalance.toDouble() ?? 0,
                  totalAccounts: summary?.debitAccountCount ?? 0,
                  dollarAmount:
                      summary?.openingDebitBalance.toStringAsFixed(2) ?? '0.00',
                  dollarRate: '129',
                ),
                TrialBalanceCard(
                  title: 'TOTAL CREDIT (CR)',
                  amount: summary?.openingCreditBalance.toDouble() ?? 0,
                  totalAccounts: summary?.creditAccountCount ?? 0,
                  dollarAmount:
                      summary?.openingCreditBalance.toStringAsFixed(2) ?? '0.00',
                  dollarRate: '129',
                ),
                TrialBalanceVarianceCard(
                  title: 'TOTAL VARIANCE',
                  debitAmount: summary?.openingDebitBalance ?? 0,
                  creditAmount: summary?.openingCreditBalance ?? 0,
                ),
                AccountingEquationValidator(),
              ],
            ),
          ),
        );
      },
    );
  }
}
