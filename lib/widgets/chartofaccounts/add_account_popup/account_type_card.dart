import 'package:flutter/material.dart';

class AccountTypeCard extends StatelessWidget {
  const AccountTypeCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      height: 150,
      width: 250,
      decoration: BoxDecoration(),
      child: Stack(
        children: [
          Column(
            spacing: 10,
            children: [
              Text(
                "1000 - 1999",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
              Text(
                "Assets",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
              Text(
                "Cash, Bank, Debtors, Property",
                style: TextStyle(fontWeight: FontWeight.w300, fontSize: 12),
              ),
            ],
          ),
          Align(
            alignment: Alignment.topRight,
            child: Container(
              decoration: BoxDecoration(
                color: colors.surface,
                border: Border.all(color: Colors.grey, width: 0.5),
                borderRadius: BorderRadius.circular(2),
              ),
              padding: EdgeInsets.symmetric(horizontal:4, vertical: 4),
              child: Text("DR DEBIT", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
            )
          )
        ],
      ),
    );
  }
}
