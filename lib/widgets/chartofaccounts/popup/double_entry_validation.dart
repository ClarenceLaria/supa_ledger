import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/chartofaccounts/trial_balance_card.dart';

class DoubleEntryValidation extends StatelessWidget {
  const DoubleEntryValidation({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      shape: Border.all(color: Colors.grey, width:2),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey, width: 2),
            ),
            child: TrialBalanceCard(
              title: "TOTAL DEBIT (DR)",
              amount: "KES 16,820.00",
              totalAllocations: 2,
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey, width: 2),
            ),
            child: TrialBalanceCard(
              title: "TOTAL CREDIT (CR)",
              amount: "KES 16,820.00",
              totalAllocations: 1,
            ),
          ),
          Card(
            shape: Border.all(color: Colors.grey, width: 2),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  spacing:5,
                  children: [
                    Text("NET LEDGER IMPACT", style: TextStyle(color: theme.colorScheme.secondary, fontSize: 14),),
                    Text("0.00 KES", style: TextStyle(color: theme.colorScheme.secondary, fontSize: 15, fontWeight: FontWeight.w500),),
                  ],
                ),
                Text("Ready for ledger commit", style: TextStyle(fontSize: 12),),
              ],
            ),
          )
        ],
      ),
    );
  }
}
