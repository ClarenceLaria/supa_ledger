import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/buttons.dart';

class ScreenFooter extends StatelessWidget {
  const ScreenFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        color: ColorScheme.of(context).surface,
        borderRadius: BorderRadius.circular(2),
      ),
      padding: EdgeInsets.all(16),
      // width: MediaQuery.sizeOf(context).width *0.8,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            width: MediaQuery.sizeOf(context).width * 0.4,
            child: Row(
              spacing: 12,
              children: [
                Icon(Icons.verified_user_outlined),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Audit Trail & Opening Balances Protection",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                        softWrap: true,
                      ),
                      Text(
                        "Once locked, opening balances create irreversible Genesis Journal Vouchers (#JV-GEN-001) registered with eTIMS KRA compliance timestamps.",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                        ),
                        softWrap: true,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          SizedBox(
            child: Row(
              spacing: 10,
              children: [
                OutlinedButton(
                  onPressed: () {},
                  child: Text("Discard Changes"),
                ),
                CustomFilledButton(
                  onPressed: () {},
                  btnText: "Save & Lock Opening Balance",
                  icon: Icons.lock_outline,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
