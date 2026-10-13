import 'package:flutter/material.dart';

class AccountSubCategoryHeader extends StatelessWidget {
  const AccountSubCategoryHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final title =
        "1000 • Current Assets (Cash, Liquid, Receivables, Inventory)";
    return Container(
      height: 30,
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey, width: 0.5)),
        color: Color.fromARGB(255, 248, 249, 255),
      ),
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title.toUpperCase(),
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
          ),
          Text(
            "Subtotal: KES 2,850,000.00 Dr",
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
          ),
        ],
      ),
    );
  }
}
