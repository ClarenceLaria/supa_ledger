
import 'package:flutter/material.dart';

class AccountTypeCard extends StatelessWidget {
  final String codeRange;
  final String accountClass;
  final List<String> examples;
  final String normal;

  const AccountTypeCard({
    super.key,
    required this.codeRange,
    required this.accountClass,
    required this.examples,
    required this.normal,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: MediaQuery.sizeOf(context).width * 0.15,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border.all(
          color: colors.secondary,
        ),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Stack(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 4,
            children: [
              Text(
                codeRange,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
              Text(
                accountClass,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
              Text(
                examples.join(', '),
                style: const TextStyle(
                  fontWeight: FontWeight.w300,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 6,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: colors.surfaceContainerHighest,
                border: Border.all(
                  color: colors.outlineVariant,
                  width: 0.5,
                ),
                borderRadius: BorderRadius.circular(2),
              ),
              child: Text(
                normal,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
