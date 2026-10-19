import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/buttons.dart';

class PopupHeader extends StatelessWidget {
  const PopupHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            child: Column(
              children: [
                Row(
                  spacing: 20,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      "Create Manual Journal Voucher",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Card(
                      child: Text(
                        "·FY2026/ M11 (Open)",
                        style: TextTheme.of(context).bodySmall,
                      ),
                    ),
                  ],
                ),
                Text(
                  "Enter balanced double-entry accounting transactions. Debits must equal Credits before posting.",
                  style: TextTheme.of(context).bodySmall,
                ),
              ],
            ),
          ),
          CustomIconButton(icon: Icons.close, toolTipText: "Close Popup", onPressed: () {Navigator.pop(context);},),
        ],
      ),
    );
  }
}
