import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CategoryTotalWidget extends StatelessWidget {
  final double categoryTotal;
  final String normal;

  const CategoryTotalWidget({
    super.key,
    required this.categoryTotal,
    required this.normal,
  });

  @override
  Widget build(BuildContext context) {
    final formattedTotal = NumberFormat("#,##0.00").format(categoryTotal);
    return SizedBox(
      child: Row(
        spacing: 20,
        children: [
          Text("Category Total Opening:", style: TextStyle(fontSize: 13)),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(width: 0.5, color: Colors.grey),
              borderRadius: BorderRadius.circular(2)
            ),
            padding: EdgeInsets.all(6),
            child: Text(
              "KES $formattedTotal $normal",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}
