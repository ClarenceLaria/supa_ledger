import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/chartofaccounts/category_total_widget.dart';
import 'package:supa_ledger/widgets/chartofaccounts/custom_badge.dart';

class AccountCardHeader extends StatelessWidget {
  const AccountCardHeader({super.key});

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
                  children: const [
                    TextSpan(
                      text: "1 ASSETS",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                      ),
                    ),
                    TextSpan(
                      text: "   (Normal Debit Balance • 1000 - 1999))",
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ],
          ),
          CategoryTotalWidget(),
        ],
      ),
    );
  }
}
