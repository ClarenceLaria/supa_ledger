import 'package:flutter/material.dart';

class StatusWidget extends StatelessWidget {
  final String type;
  final String text;

  const StatusWidget({
    super.key,
    required this.text,
    required this.type,
  });

  static const Color headerColor = Color(0xFF344054);

  @override
  Widget build(BuildContext context) {
    if (type == 'none') {
      return const Text(
        '–',
        style: TextStyle(color: headerColor),
      );
    }

    final isLive = type == 'live';
    final color = isLive
        ? const Color(0xFF047857)
        : const Color(0xFF1D3557);
    final background = isLive
        ? const Color(0xFFD1FAE5)
        : const Color(0xFFE5EDFA);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: background,
        border: Border.all(
          color: isLive
              ? const Color(0xFF6EE7B7)
              : const Color(0xFFB9C9E4),
        ),
        borderRadius: BorderRadius.circular(3),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isLive ? Icons.circle : Icons.account_balance_outlined,
            size: 13,
            color: color,
          ),
          const SizedBox(width: 7),
          Text(
            text,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}