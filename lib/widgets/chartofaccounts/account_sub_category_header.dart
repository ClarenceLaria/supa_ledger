import 'package:intl/intl.dart';
import 'package:flutter/material.dart';

class AccountaccountSubtypeHeader extends StatelessWidget {
  final String codeStart;
  final String codeEnd;
  final String accountSubtypeTitle;
  final double subTotal;
  final String normal;

  const AccountaccountSubtypeHeader({
    super.key,
    required this.codeEnd,
    required this.codeStart,
    required this.accountSubtypeTitle,
    required this.subTotal,
    required this.normal,
  });

  @override
  Widget build(BuildContext context) {
    final title =
        "$codeStart - $codeEnd • $accountSubtypeTitle";
    final formatedSubTotal = NumberFormat('#,##0.00').format(subTotal);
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
            "Subtotal: KES $formatedSubTotal $normal",
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
          ),
        ],
      ),
    );
  }
}
