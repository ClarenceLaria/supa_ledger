import 'package:flutter/material.dart';

class TrialBalanceCard extends StatelessWidget {
  final String title;
  final int? totalAccounts;
  final String amount;
  final String dollarAmount;
  final String dollarRate;

  const TrialBalanceCard({
    super.key,
    required this.title,
    this.totalAccounts,
    required this.amount,
    required this.dollarAmount,
    required this.dollarRate,
  });

  @override
  Widget build(BuildContext context) {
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
              Text(
                title,
                style: Theme.of(context).textTheme.labelLarge,
              ),

              Text(
                amount,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              Text(
                "≈ USD $dollarAmount @ $dollarRate",
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ],
          ),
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
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
