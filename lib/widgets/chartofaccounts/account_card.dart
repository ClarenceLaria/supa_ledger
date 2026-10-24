import 'package:flutter/material.dart';
import 'package:supa_ledger/features/accounts/domain/charts_of_accounts_model.dart';
import 'package:supa_ledger/models/account_type.dart';
import 'package:supa_ledger/widgets/chartofaccounts/account_card_header.dart';
import 'package:supa_ledger/widgets/chartofaccounts/table/account_data_table.dart';
import 'package:supa_ledger/widgets/chartofaccounts/account_sub_category_header.dart';

class AccountCard extends StatelessWidget {
  final FullHierarchy accountType;

  const AccountCard({
    super.key,
    required this.accountType,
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
            AccountCardHeader(accountNumber: accountType.accountNumber, categoryCodeRange: category.categoryCodeRange,categoryTitle: category.categoryTitle,categoryTotal: category.categoryTotal,normal: category.normal,),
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
