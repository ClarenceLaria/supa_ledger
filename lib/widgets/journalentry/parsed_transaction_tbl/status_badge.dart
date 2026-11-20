import 'package:flutter/material.dart';
import 'package:supa_ledger/features/mpesa_statement/presentation/models/mpesa_review_item.dart';

class StatusBadge extends StatelessWidget {
  final MpesaReviewItem transaction;
  final bool ready;

  const StatusBadge({
    super.key,
    required this.ready,
    required this.transaction
  });

  @override
  Widget build(BuildContext context) {
    final missingDescription = transaction.hasMissingDescription;

    final label = ready
        ? 'Classified'
        : missingDescription
            ? 'Review Required'
            : 'Action Required';

    final color = ready
        ? Colors.green
        : missingDescription
            ? Colors.orange
            : Colors.orange;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        border: Border.all(color: color.withValues(alpha: 0.3)),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          color: color.shade700,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}