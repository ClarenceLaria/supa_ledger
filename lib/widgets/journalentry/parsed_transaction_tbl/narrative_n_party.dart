import 'package:flutter/material.dart';
import 'package:supa_ledger/features/mpesa_statement/presentation/models/mpesa_review_item.dart';

class NarrativeNParty extends StatelessWidget {
  final MpesaReviewItem transaction;
  final bool missingDescription;

  const NarrativeNParty({
    super.key,
    required this.transaction,
    required this.missingDescription,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          transaction.details.trim().isEmpty
              ? 'Description unavailable'
              : transaction.details,
          style: TextStyle(
            fontSize: 12,
            color: missingDescription ? Colors.orange.shade800 : null,
            fontWeight: missingDescription
                ? FontWeight.w500
                : FontWeight.normal,
          ),
        ),

        if (transaction.isTillTransaction) ...[
          if (transaction.otherParty?.isNotEmpty == true)
            Text(
              'Party: ${transaction.otherParty}',
              style: theme.textTheme.bodySmall,
            ),
          if (transaction.transactionType?.isNotEmpty == true)
            Text(
              transaction.transactionType!,
              style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.primary),
            ),
        ],

        if (missingDescription)
          const Text(
            'Requires review',
            style: TextStyle(color: Colors.orange, fontSize: 10),
          ),
      ],
    );
  }
}
