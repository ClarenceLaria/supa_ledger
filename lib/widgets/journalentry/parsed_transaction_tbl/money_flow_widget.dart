import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MoneyFlowWidget extends StatelessWidget {
  final double amount;
  final Color color;

  const MoneyFlowWidget({
    super.key,
    required this.amount,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      amount == 0
          ? '-'
          : _formatCurrency(amount),
      textAlign: TextAlign.right,
      style: TextStyle(
        color: amount > 0 ? color : null,
        fontWeight: FontWeight.w600,
      ),
    );
  }
    String _formatCurrency(double amount) {
    return NumberFormat.currency(
      symbol: 'KES ',
      decimalDigits: 2,
    ).format(amount);
  }
}