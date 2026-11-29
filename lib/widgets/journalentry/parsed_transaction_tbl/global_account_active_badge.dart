import 'package:flutter/material.dart';

class GlobalAccountActiveBadge extends StatelessWidget {
  final String transactionCount;

  const GlobalAccountActiveBadge({super.key, required this.transactionCount,});

  static const Color _greenBackground = Color(0xFFECFDF3);
  static const Color _green = Color(0xFF059669);
  
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 7,
        vertical: 3,
      ),
      decoration: BoxDecoration(
        color: _greenBackground,
        borderRadius: BorderRadius.circular(2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.circle,
            size: 7,
            color: _green,
          ),
          const SizedBox(width: 5),
          Text(
            'Unified Holding Account Active · '
            '$transactionCount Transactions Linked',
            style: const TextStyle(
              color: Color(0xFF047857),
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}