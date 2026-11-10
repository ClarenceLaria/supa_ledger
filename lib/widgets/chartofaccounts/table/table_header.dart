import 'package:flutter/material.dart';

class TableHeader extends StatelessWidget {
  final String text;
  final int maxLines;
  final TextAlign textAlign;

  static const Color headerColor = Color(0xFF344054);

  const TableHeader({super.key,required this.text, this.maxLines = 1, this.textAlign=TextAlign.start});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46,
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Text(
        text,
        maxLines: maxLines,
        textAlign: textAlign,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.3,
          color: headerColor,
        ),
      ),
    );
  }
}

class CustomTableCell extends StatelessWidget {
  final Widget child;

  const CustomTableCell({super.key, required this.child,});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 10,
      ),
      child: child,
    );
  }
}