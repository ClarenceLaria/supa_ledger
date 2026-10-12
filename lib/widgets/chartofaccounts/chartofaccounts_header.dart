import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/buttons.dart';
import 'package:supa_ledger/widgets/chartofaccounts/chartofaccounts_header_buttons.dart';

class ChartofaccountsHeader extends StatelessWidget {
  const ChartofaccountsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 300,
                child: Text(
                  "Charts of Accounts & Opening Trial Balance",
                  style: textTheme.headlineMedium,
                ),
              ),
              SizedBox(
                width: 450,
                child: Text.rich(
                  TextSpan(
                    text:
                        "Establish initial opening balances and configure account categories, opening balances must satisfy ",
                    style: textTheme.bodySmall,
                    children: <InlineSpan>[
                      TextSpan(
                        text: "Debit = Credit",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          ChartofaccountsHeaderButtons(),
        ],
      ),
    );
  }
}
