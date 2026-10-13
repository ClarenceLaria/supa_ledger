import 'package:flutter/material.dart';

class AccountingEquationValidator extends StatelessWidget {
  const AccountingEquationValidator({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.tertiary;
    return SizedBox(
      width: MediaQuery.sizeOf(context).width * 0.2,
      child: Card(
        shape: Border.all(color: Theme.of(context).colorScheme.tertiary),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            spacing: 10,
            children: [
              Icon(Icons.balance_outlined, color: color),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: MediaQuery.sizeOf(context).width * 0.15,
                    child: Text(
                      "Accounting Equation Satisfied",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: color,
                      ),
                      softWrap: true,
                    ),
                  ),
                  SizedBox(
                    width: MediaQuery.sizeOf(context).width * 0.15,
                    child: Text(
                      "Assets = Liabilities + Equity (KES 3.25M = 980K + 2.27M). Ledger is eligible for lock.",
                      softWrap: true,
                      style: TextStyle(fontSize: 12, ),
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
}
