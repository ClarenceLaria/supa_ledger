import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/level_indicator.dart';

class ProgressIndicatorWidget extends StatelessWidget {
  const ProgressIndicatorWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Row(
        children: [
          LevelIndicatorWidget(),
        ],
      ),
    );
  }
}
