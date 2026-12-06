import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/accounting_period_popup/summary_container.dart';

class AccountingPeriodSummary extends StatelessWidget {
  const AccountingPeriodSummary({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SummaryContainer(title: "ACTIVE PERIOD", subTitle: "FY2026/M11",),
          SummaryContainer(title: "FISCAL CALENDAR YEAR", subTitle: "Calendar FY2026", description: "01 Jan 2026 - 31 Dec 2026",),
          SummaryContainer(title: "PERIOD LOCKING STATE", subTitle: "10 Closed/ Locked", description: "Archived to General Journal", icon: Icons.lock_outline,),
          SummaryContainer(title: "NEXT CUTOFF & FILING", subTitle: "05 Dec 2026 (Grace End)", description: "KRA VAT Return: 20 Dec", icon: Icons.verified_outlined, iconColor: theme.colorScheme.secondary,),
        ],
      ),
    );
  }
}