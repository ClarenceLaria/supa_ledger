import 'package:flutter/material.dart';
import 'package:supa_ledger/features/accounts/domain/account_type_model.dart';
import 'package:supa_ledger/widgets/chartofaccounts/account_card_header.dart';
import 'package:supa_ledger/widgets/chartofaccounts/table/account_data_table.dart';
import 'package:supa_ledger/widgets/chartofaccounts/account_sub_category_header.dart';

class AccountCard extends StatelessWidget {
  final AccountTypeModel accountType;
  final int accountNumber;

  const AccountCard({
    super.key,
    required this.accountNumber,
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
            AccountCardHeader(accountType: accountType,accountNumber: accountNumber,),
            for (final accountSubtype in accountType.accountSubtypes) ...[
            AccountaccountSubtypeHeader(accountSubtypeTitle: accountSubtype.name, codeEnd: accountSubtype.codeEnd.toString(), codeStart: accountSubtype.codeStart.toString(),normal: accountSubtype.normalBalance!, subTotal: accountSubtype.openingBalanceCents.toDouble(),),
            AccountBalanceTable(accountsData: accountSubtype.accounts,subType: accountSubtype.name,normal: accountType.normalBalance, sixthTitle: 'DARAJA / BANK RAIL')
            ],
          ],
        ),
      ),
    );
  }
}
