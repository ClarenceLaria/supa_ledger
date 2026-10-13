import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/chartofaccounts/accounting_equation_validator.dart';
import 'package:supa_ledger/widgets/chartofaccounts/trial_balance_card.dart';
import 'package:supa_ledger/widgets/chartofaccounts/trial_balance_variance_card.dart';

class OpeningTrialBalance extends StatelessWidget {
  const OpeningTrialBalance({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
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
          TrialBalanceCard(title: "TOTAL DEBIT (DR)", amount: "KES 3,250,000.00", dollarAmount: "25,193.80", dollarRate: "129.00", totalAccounts: 7,),
          TrialBalanceCard(title: "TOTAL CREDIT (DR)", amount: "KES 3,250,000.00", dollarAmount: "25,193.80", dollarRate: "129.00", totalAccounts: 7,),
          TrialBalanceVarianceCard(title: "TOTAL DEBIT (DR)", debitAmount: 3250001, creditAmount: 3250000),
          AccountingEquationValidator(),
        ],
      ),
    );
  }
}
