import 'package:flutter/material.dart';

class SuffixTextContainer extends StatelessWidget {
  final Color bgColor;
  final Color textColor;
  final String text;

  const SuffixTextContainer({
    super.key,
    required this.bgColor,
    required this.textColor,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Container(
        decoration: BoxDecoration(
          color: bgColor,
          border: Border.all(
            color: Colors.grey.shade300,
          ), // Subtle button border
          borderRadius: BorderRadius.circular(2),
        ),
        padding: EdgeInsets.symmetric(horizontal: 4.0),
        margin: EdgeInsets.symmetric(vertical: 4.0),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 11.0,
            fontWeight: FontWeight.normal,
            color: textColor,
          ),
        ),
      ),
    );
  }
}
