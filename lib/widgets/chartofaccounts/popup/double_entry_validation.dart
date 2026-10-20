import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/chartofaccounts/trial_balance_card.dart';

class DoubleEntryValidation extends StatelessWidget {
  const DoubleEntryValidation({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 750;

        final debitCard = TrialBalanceCard(
          title: 'TOTAL DEBIT (DR)',
          amount: 'KES 16,820.00',
          totalAllocations: 2,
          color: Colors.white,
          height: 90,
          vertPadding: 10,
        );

        final creditCard = TrialBalanceCard(
          title: 'TOTAL CREDIT (CR)',
          amount: 'KES 16,820.00',
          totalAllocations: 1,
          color: Colors.white,
          height: 90,
          vertPadding: 10,
        );

        final netImpact = Card(
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            side: BorderSide(color: theme.colorScheme.secondary, width: 0.5),
            borderRadius: BorderRadius.circular(2),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'NET LEDGER IMPACT',
                  style: TextStyle(
                    color: theme.colorScheme.secondary,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  '0.00 KES',
                  style: TextStyle(
                    color: theme.colorScheme.secondary,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Ready for ledger commit',
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
        );

        if (isWide) {
          return Card(
            shape: RoundedRectangleBorder(
              side: BorderSide(color: Colors.grey.shade700, width: 0.5),
              borderRadius: BorderRadiusGeometry.circular(2),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Double-Entry Real-time Verification", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),),
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: theme.colorScheme.secondary, width: 0.5),
                          borderRadius: BorderRadius.circular(2),
                          color: Color.fromARGB(255, 201, 247, 230),
                        ),
                        padding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                        child: Row(children: [
                          Icon(Icons.check_circle_rounded,size: 16, color: theme.colorScheme.secondary,),
                          const SizedBox(width: 8),
                          Text("Balanced (Variance: KES 0.00)", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: theme.colorScheme.secondary),),
                        ],),
                      )
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: debitCard),
                      const SizedBox(width: 12),
                      Expanded(child: creditCard),
                      const SizedBox(width: 12),
                      Expanded(child: netImpact),
                    ],
                  ),
                ],
              ),
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            debitCard,
            const SizedBox(height: 8),
            creditCard,
            const SizedBox(height: 8),
            netImpact,
          ],
        );
      },
    );
  }
}
