
import 'package:flutter/material.dart';

class PdfSelectorHeader extends StatelessWidget {
  const PdfSelectorHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            border: Border.all(
              color: Colors.grey
            ),
            borderRadius: BorderRadius.circular(3),
          ),
          child: Icon(
            Icons.lock_open_outlined,
            color: Colors.green.shade800,
            size: 19,
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Stage A: PDF Statement Ingestion & Decryption Dock',
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 2),

              Text(
                'Decrypt encrypted official statements issued by '
                'Safaricom PLC for automated ledger reconciliation.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: Colors.grey.shade600,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(width: 12),

        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 7,
          ),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            border: Border.all(
              color: Colors.grey,
            ),
            borderRadius: BorderRadius.circular(3),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.verified_user_outlined,
                size: 13,
                color: Colors.green.shade800,
              ),

              const SizedBox(width: 6),

              Text(
                '256-bit AES Cryptographic Verification',
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
