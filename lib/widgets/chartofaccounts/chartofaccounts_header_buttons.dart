import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/buttons.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/add_account_popup.dart';

class ChartofaccountsHeaderButtons extends StatelessWidget {
  const ChartofaccountsHeaderButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10,
      children: [
        SizedBox(
          width: 140,
          height: 52,
          child: CustomOutlinedButton(
            btnText: "Add Custom Account",
            icon: Icons.add,
            onPressed: () {
              showDialog<void>(
                context: context,
                barrierDismissible: true,
                builder: (dialogContext) {
                  return AddAccountPopup();
                }
              );
            }
          ),
        ),
        SizedBox(
          width: 180,
          height: 52,
          child: CustomFilledButton(
            btnText: "Save & Lock Opening Balance",
            icon: Icons.lock_clock_outlined,
          ),
        ),
      ],
    );
  }
}
