import 'package:flutter/material.dart';

class CategoryTotalWidget extends StatelessWidget {
  const CategoryTotalWidget({super.key});

  @override
  Widget build(BuildContext context) {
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
              "KES 3,250,000.00 Dr",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}
