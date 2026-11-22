import 'package:flutter/material.dart';
import 'package:supa_ledger/features/mpesa_statement/presentation/models/mpesa_review_item.dart';

class SelectedIdsStatsShower extends StatelessWidget {
  final int selectedIdsLength;
  final List<MpesaReviewItem> selectedTransactions;
  final String selectedIdsAmount;

  const SelectedIdsStatsShower({super.key, required this.selectedIdsLength, required this.selectedIdsAmount, required this.selectedTransactions,});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.green.withValues(alpha: 0.2),
        // border: Border.all(color: Colors.green.shade200),
        borderRadius: BorderRadius.circular(5),
      ),
      width: 400,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            '$selectedIdsLength selected '
            '• $selectedIdsAmount • ',
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
          FilledButton.icon(
            onPressed: selectedTransactions.length != 2 ? (){} : (){},
            icon: const Icon(Icons.link, size: 16),
            label: const Text('Consolidate into 1 Entry'),
          ),
        ],
      ),
    );
  }
}
