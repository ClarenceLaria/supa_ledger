import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/icon_container.dart';

class AccountingPeriodPopupHeader extends StatelessWidget {
  const AccountingPeriodPopupHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      children: [
        IconContainer(iconColor: colors.secondary, bgColor: Colors.black, borderColor: Colors.black, icon: Icons.calendar_month_outlined),
        
      ],
    );
  }
}