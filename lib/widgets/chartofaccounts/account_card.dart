import 'package:flutter/material.dart';
import 'package:supa_ledger/data/account_data.dart';
import 'package:supa_ledger/widgets/chartofaccounts/account_card_header.dart';
import 'package:supa_ledger/widgets/chartofaccounts/account_data_table.dart';
import 'package:supa_ledger/widgets/chartofaccounts/account_sub_category_header.dart';

class AccountCard extends StatelessWidget {
  const AccountCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Card(
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Colors.grey, width: 0.5),
          borderRadius: BorderRadiusGeometry.circular(2)
        ),
        child: Column(
          children: [
            AccountCardHeader(accountNumber: 1, categoryCodeRange: "1000 - 1999",categoryTitle: "ASSETS",categoryTotal: 3250000,normal: 'DR',),
            AccountSubCategoryHeader(subCategoryCode: "1000", subCategoryTitle: "Current Assets (Cash, Liquid, Receivables, Inventory)",normal: "DR", subTotal: 2850000,),
            AccountBalanceTable(accountsData: accounts, sixthTitle: 'DARAJA / BANK RAIL')
          ],
        ),
      ),
    );
  }
}
