import 'package:flutter/material.dart';

class TrialBalanceVarianceCard extends StatelessWidget {
  final String title;
  final int debitAmount;
  final int creditAmount;

  const TrialBalanceVarianceCard({
    super.key,
    required this.title,
    required this.debitAmount,
    required this.creditAmount,
  });

  @override
  Widget build(BuildContext context) {
    final variance = debitAmount - creditAmount;
    final color = variance == 0
        ? Theme.of(context).colorScheme.tertiary
        : Colors.red;
    final description = variance == 0
        ? "Zero variance recorded"
        : "Variance recorded";
    return Container(
      decoration: BoxDecoration(
        border: Border(right: BorderSide(color: Colors.grey)),
      ),
      width: MediaQuery.sizeOf(context).width * 0.175,
      height: MediaQuery.sizeOf(context).height * 0.12,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title, style: Theme.of(context).textTheme.labelLarge),

          Row(
            spacing: 10,
            children: [
              Text(
                "KES \$${variance.toStringAsFixed(2)}",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              Icon(Icons.check_circle_outline, color: color),
            ],
          ),
          Text(
            description,
            style: TextStyle(
              fontSize: Theme.of(context).textTheme.labelLarge?.fontSize,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
