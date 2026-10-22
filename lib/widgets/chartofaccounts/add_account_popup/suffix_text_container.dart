import 'package:flutter/material.dart';

class SuffixTextContainer extends StatelessWidget {
  final Color bgColor;
  final Color textColor;
  final String text;
  final bool hasMargin;
  final double vertpadding;

  const SuffixTextContainer({
    super.key,
    required this.bgColor,
    required this.textColor,
    required this.text,
    this.hasMargin = true,
    this.vertpadding = 3,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Container(
        // height: double.infinity,
        decoration: BoxDecoration(
          color: bgColor,
          border: Border.all(
            color: Colors.grey.shade300,
          ), // Subtle button border
          borderRadius: BorderRadius.circular(2),
        ),
        padding: EdgeInsets.symmetric(horizontal: 6, vertical:vertpadding),
        margin: hasMargin ? EdgeInsets.symmetric(vertical: 4.0) : EdgeInsets.zero,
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
