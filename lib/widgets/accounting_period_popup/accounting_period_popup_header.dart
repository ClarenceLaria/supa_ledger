import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/icon_container.dart';

class AccountingPeriodPopupHeader extends StatelessWidget {
  const AccountingPeriodPopupHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Row(
        children: [
          IconContainer(iconColor: colors.secondary, bgColor: Colors.black, borderColor: Colors.black, icon: Icons.calendar_month_outlined),
          SizedBox(width: 20,),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Accounting & Fiscal Period Management", style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w700),),
              SizedBox(height: 5,),
              Text(
                "Govern fiscal calendars, institute hard/soft posting locks, manage KRA withholding cut-offs, and certify period closeouts for accurate financial statement reporting.",
                style: theme.textTheme.bodySmall,
              ),
            ],
          )
        ],
      ),
    );
  }
}