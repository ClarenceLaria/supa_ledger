import 'package:flutter/material.dart';

class TrialBalanceCard extends StatelessWidget {
  final String title;
  final int? totalAccounts;
  final String amount;
  final String? dollarAmount;
  final String? dollarRate;
  final int? totalAllocations;

  const TrialBalanceCard({
    super.key,
    required this.title,
    this.totalAccounts,
    required this.amount,
    this.dollarAmount,
    this.dollarRate,
    this.totalAllocations,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        border: Border(right: BorderSide(color: Colors.grey)),
      ),
      width: MediaQuery.sizeOf(context).width * 0.175,
      height: MediaQuery.sizeOf(context).height * 0.12,
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(title, style: theme.textTheme.labelLarge),

              Text(
                amount,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              if (dollarAmount != null && dollarRate != null) ...[
                Text(
                  "≈ USD $dollarAmount @ $dollarRate",
                  style: theme.textTheme.labelLarge,
                ),
              ],
              if (totalAllocations != null) ...[
                Text(
                  "$totalAllocations Allocation lines",
                  style: TextStyle(
                    fontSize: theme.textTheme.bodySmall?.fontSize,
                    color: theme.colorScheme.secondary,
                  ),
                ),
              ],
            ],
          ),
          if (totalAccounts != null) ...[
            Align(
              alignment: Alignment.topRight,
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(2),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    "$totalAccounts Accts",
                    style: theme.textTheme.bodySmall,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
