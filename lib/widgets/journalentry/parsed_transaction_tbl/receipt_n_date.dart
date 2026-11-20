import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:supa_ledger/features/mpesa_statement/presentation/models/mpesa_review_item.dart';

class ReceiptNDate extends StatelessWidget {
  final MpesaReviewItem transaction;
  final bool mounted;

  const ReceiptNDate({
    super.key,
    required this.transaction,
    required this.mounted,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Flexible(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFF2F4F7),
                  borderRadius: BorderRadius.circular(3),
                ),
                child: Text(
                  transaction.receiptNumber,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 11,
                  ),
                ),
              ),
            ),
            IconButton(
              tooltip: 'Copy receipt number',
              visualDensity: VisualDensity.compact,
              iconSize: 15,
              padding: EdgeInsets.zero,
              onPressed: () async {
                await Clipboard.setData(
                  ClipboardData(text: transaction.receiptNumber),
                );

                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Receipt copied')),
                  );
                }
              },
              icon: const Icon(Icons.copy),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          DateFormat('dd MMM HH:mm:ss').format(transaction.completionTime),
          style: theme.textTheme.bodySmall,
        ),
      ],
    );
  }
}
