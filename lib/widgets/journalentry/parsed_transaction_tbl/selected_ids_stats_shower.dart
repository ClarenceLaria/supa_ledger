import 'package:flutter/material.dart';

class SelectedIdsStatsShower extends StatelessWidget {
  final int selectedIdsLength;
  final String selectedIdsAmount;

  const SelectedIdsStatsShower({super.key, required this.selectedIdsLength, required this.selectedIdsAmount,});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.green.withValues(alpha: 0.06),
        border: Border.all(color: Colors.green.shade200),
        borderRadius: BorderRadius.circular(5),
      ),
      child: Text(
        '$selectedIdsLength selected '
        '• $selectedIdsAmount',
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }
}
