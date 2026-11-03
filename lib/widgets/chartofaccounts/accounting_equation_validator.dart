import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:supa_ledger/widgets/chartofaccounts/custom_badge.dart';

class AccountingEquationValidator extends StatelessWidget {
  const AccountingEquationValidator({super.key,});

  final isSatisfied = true;

  @override
  Widget build(BuildContext context) {
    final color = isSatisfied
        ? Theme.of(context).colorScheme.secondary
        : Colors.red;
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
                      "Assets = Liabilities + Equity (KES 3.25M = 980K + 2.27M). Ledger is eligible for lock.",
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
}
