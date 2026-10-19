import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/buttons.dart';

class PopupHeader extends StatelessWidget {
  const PopupHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final onSurfaceColor = Color.fromARGB(255, 248, 249, 255);
    return Container(
      padding: EdgeInsets.all(10),
      color: theme.colorScheme.surface,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  spacing: 20,
                  children: [
                    Text(
                      "Create Manual Journal Voucher",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Card(
                      color: onSurfaceColor,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: theme.colorScheme.secondary, width:0.5),
                        borderRadius: BorderRadiusGeometry.circular(2),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 4),
                        child: Text(
                          "⬤ FY2026/ M11 (Open)",
                          style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.secondary),
                        ),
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
