import 'package:flutter/material.dart';

class NormalFieldContainer extends StatelessWidget {
  final String normal;

  const NormalFieldContainer({super.key, required this.normal});

  @override
  Widget build(BuildContext context) {
    const Color debitColor = Color(0xFFE1ECFF);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: debitColor,
        borderRadius: BorderRadius.circular(2),
      ),
      child: Text(
        normal,
        style: TextTheme.of(
          context,
        ).bodyMedium?.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }
}
