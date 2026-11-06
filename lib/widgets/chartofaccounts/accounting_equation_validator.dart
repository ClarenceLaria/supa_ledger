import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/charts_of_accounts.dart';
import 'package:supa_ledger/widgets/chartofaccounts/custom_badge.dart';
import 'package:supa_ledger/widgets/error_message.dart';

class AccountingEquationValidator extends StatelessWidget {
  const AccountingEquationValidator({super.key,});

  @override
  Widget build(BuildContext context) {
    return Consumer<ChartsOfAccountsViewModel>(
      builder: (context, provider, child) {
        final isLoading = provider.isAccountingEquationLoading;
        final isSatisfied = provider.accountingEqtnDifference == 0;
        final color = isSatisfied
          ? Theme.of(context).colorScheme.secondary
          : Colors.red;

        if(provider.accountingEquationError != null){
          print('Error: ${provider.accountingEquationError!}');
          return ErrorMessage(message: "Error has occured", onRetry: provider.startAccountingEquation);
        }
        
        if(provider.accountingEquation.isEmpty && !isLoading){
          return ErrorMessage(message: 'Could not fetch Accounting Equation', onRetry: provider.startAccountingEquation);
        }
        print('accounting eqtn: ${provider.accountingEquation}, ${provider.liabilitiesAndEquityCents} - ${provider.totalAssetsCents}');
        final formatter = NumberFormat.compact();

        final assets = formatter.format(provider.totalAssetsCents);
        final liabilities = formatter.format(provider.totalLiabilitiesCents);
        final equity = formatter.format(provider.totalEquityCents);
        return SizedBox(
          width: MediaQuery.sizeOf(context).width * 0.2,
          child: Card(
            shape: Border.all(color: color, width: 0.5),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                spacing: 10,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 40,
                    height: 40,
                    child: CustomBadge(
                      color: color,
                      childWidget: isSatisfied ? const Icon(
                        Icons.balance_outlined,
                        color: Colors.white,
                      ) : FaIcon(FontAwesomeIcons.scaleUnbalanced, color: Colors.white,),
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: MediaQuery.sizeOf(context).width * 0.14,
                        child: Text(
                          isSatisfied ? "Accounting Equation Satisfied" : "Accounting Equation Not Satisfied",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: color,
                          ),
                          softWrap: true,
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.sizeOf(context).width * 0.14,
                        child: Text(
                          "Assets = Liabilities + Equity (KES $assets = $liabilities + $equity). Ledger is eligible for lock.",
                          softWrap: true,
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      }
    );
  }
}
