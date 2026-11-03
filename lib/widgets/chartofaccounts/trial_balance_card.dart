import 'package:flutter/material.dart';

class TrialBalanceCard extends StatelessWidget {
  final String title;
  final int? totalAccounts;
  final double amount;
  final String? dollarAmount;
  final String? dollarRate;
  final int? totalAllocations;
  final Color? color;
  final double? height;
  final double? width;
  final double? vertPadding;

  const TrialBalanceCard({
    super.key,
    required this.title,
    this.totalAccounts,
    required this.amount,
    this.dollarAmount,
    this.dollarRate,
    this.totalAllocations,
    this.color = Colors.transparent,
    this.height,
    this.width,
    this.vertPadding,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: color,
        border: height != null ? Border.all(color: Colors.grey.shade700, width: 0.5): Border(right: BorderSide(color: Colors.grey)),
      ),
      width: width ?? MediaQuery.sizeOf(context).width * 0.175,
      height: height ?? MediaQuery.sizeOf(context).height * 0.12,
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: vertPadding ?? 0),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(title, style: theme.textTheme.labelLarge),

              Text(
                'KES ${(amount).toStringAsFixed(2)}',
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
