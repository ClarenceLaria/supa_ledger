import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/chartofaccounts/category_total_widget.dart';
import 'package:supa_ledger/widgets/chartofaccounts/custom_badge.dart';

class AccountCardHeader extends StatelessWidget {
  final String categoryTitle;
  final int accountNumber;
  final String categoryCodeRange;
  final String normal;
  final double categoryTotal;

  const AccountCardHeader({
    super.key,
    required this.categoryTitle,
    required this.accountNumber,
    required this.categoryCodeRange,
    required this.normal,
    required this.categoryTotal,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      padding: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey, width: 1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            spacing: 10,
            children: [
              SizedBox(
                height: 30,
                width: 30,
                child: CustomBadge(
                  color: Colors.black,
                  childWidget: Text(
                    "1",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: "$accountNumber ${categoryTitle.toUpperCase()}",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                      ),
                    ),
                    TextSpan(
                      text: "   (Normal Debit Balance • $categoryCodeRange))",
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ],
          ),
          CategoryTotalWidget(categoryTotal: categoryTotal,normal: normal,),
        ],
      ),
    );
  }
}
