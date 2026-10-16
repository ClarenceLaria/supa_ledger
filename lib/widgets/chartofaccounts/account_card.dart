import 'package:flutter/material.dart';
import 'package:supa_ledger/data/account_data.dart';
import 'package:supa_ledger/models/account_category.dart';
import 'package:supa_ledger/widgets/chartofaccounts/account_card_header.dart';
import 'package:supa_ledger/widgets/chartofaccounts/account_data_table.dart';
import 'package:supa_ledger/widgets/chartofaccounts/account_sub_category_header.dart';

class AccountCard extends StatelessWidget {
  final AccountCategoryData category;

  const AccountCard({
    super.key,
    required this.category,
  });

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
            AccountCardHeader(accountNumber: category.accountNumber, categoryCodeRange: category.categoryCodeRange,categoryTitle: category.categoryTitle,categoryTotal: category.categoryTotal,normal: category.normal,),
            for (final subCategory in category.subcategories) ...[
            AccountSubCategoryHeader(subCategoryCode: subCategory.subCategoryCode, subCategoryTitle: subCategory.subCategoryTitle,normal: subCategory.normal, subTotal: subCategory.subTotal,),
            AccountBalanceTable(accountsData: subCategory.accounts, sixthTitle: 'DARAJA / BANK RAIL')
            ],
          ],
        ),
      ),
    );
  }
}
