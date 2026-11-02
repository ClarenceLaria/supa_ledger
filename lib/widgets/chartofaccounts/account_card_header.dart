import 'package:flutter/material.dart';
import 'package:supa_ledger/features/accounts/domain/account_type_model.dart';
import 'package:supa_ledger/widgets/chartofaccounts/category_total_widget.dart';
import 'package:supa_ledger/widgets/chartofaccounts/custom_badge.dart';

class AccountCardHeader extends StatelessWidget {
  final AccountTypeModel accountType;
  final int accountNumber;

  const AccountCardHeader({
    super.key,
    required this.accountType,
    required this.accountNumber,
  });

  @override
  Widget build(BuildContext context) {
    final normal = accountType.normalBalance;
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
                    accountNumber.toString(),
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: accountType.name.toUpperCase(),
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                      ),
                    ),
                    TextSpan(
                      text: "   (Normal Debit Balance • ${accountType.codeStart} - ${accountType.codeEnd}))",
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ],
          ),
          CategoryTotalWidget(categoryTotal: accountType.openingBalanceCents.toDouble(), normal: normal,),
        ],
      ),
    );
  }
}
