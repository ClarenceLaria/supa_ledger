import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/add_account_form.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/level_indicator.dart';

class ProgressIndicatorWidget extends StatelessWidget {
  const ProgressIndicatorWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Consumer<AddAccountFormProvider>(
      builder: (context, provider, child) {
        return Card(
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(2)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Row(
              spacing: 16,
              children: [
                LevelIndicatorWidget(level: "1", levelTitle: "Category", isComplete: provider.currentStep>=1,),
                Icon(Icons.chevron_right_outlined,size: 16, color: theme.colorScheme.secondary,),
                LevelIndicatorWidget(level: "2", levelTitle: "Sub-Type",isComplete: provider.currentStep==2,),
                Icon(Icons.chevron_right_outlined,size: 16, color: theme.colorScheme.secondary,),
                LevelIndicatorWidget(level: "3", levelTitle: "Sub-Type", isComplete: provider.accountName.trim().isNotEmpty && provider.openingBalanceCents != 0,),
              ],
            ),
          ),
        );
      }
    );
  }
}
