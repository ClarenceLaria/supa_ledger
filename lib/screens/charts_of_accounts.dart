import 'package:flutter/material.dart';
import 'package:supa_ledger/data/account_data.dart';
import 'package:supa_ledger/widgets/chartofaccounts/account_card.dart';
import 'package:supa_ledger/widgets/chartofaccounts/chartofaccounts_header.dart';
import 'package:supa_ledger/widgets/chartofaccounts/opening_trial_balance.dart';
import 'package:supa_ledger/widgets/chartofaccounts/screen_footer.dart';

class ChartsOfAccounts extends StatelessWidget {
  const ChartsOfAccounts({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return SingleChildScrollView(
      child: Container(
        color: colors.surface,
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          spacing: 20,
          children: [
            ChartofaccountsHeader(),
            OpeningTrialBalance(),
            for (final category in accountCategoriesData) ...[
              AccountCard(category: category),
            ],
            ScreenFooter(),
          ],
        ),
      ),
    );
  }
}
