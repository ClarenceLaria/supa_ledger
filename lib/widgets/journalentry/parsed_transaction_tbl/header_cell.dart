import 'package:flutter/material.dart';

class HeaderCell extends StatelessWidget {
  final Widget? child;
  final String text;
  final TextAlign? textAlign;

  const HeaderCell({
    super.key,
    this.child,
    required this.text,
    this.textAlign = TextAlign.left,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 10,
      ),
      child: child ??
          Text(
            text,
            textAlign: textAlign,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
            ),
          ),
    );
  }
}