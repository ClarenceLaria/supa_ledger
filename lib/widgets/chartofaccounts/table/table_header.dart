import 'package:flutter/material.dart';

class TableHeader extends StatelessWidget {
  final String text;
  final TextAlign textAlign;
  final int maxLines;

  const TableHeader({
    super.key,
    required this.text,
    this.textAlign = TextAlign.left,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 12,
      ),
      child: Text(
        text,
        textAlign: textAlign,
        maxLines: maxLines,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          fontWeight: FontWeight.w700,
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