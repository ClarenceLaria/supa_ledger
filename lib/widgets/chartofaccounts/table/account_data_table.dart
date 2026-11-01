import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supa_ledger/features/accounts/domain/ledger_account.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/add_account_form.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/charts_of_accounts.dart';
import 'package:supa_ledger/widgets/chartofaccounts/table/balance_field.dart';
import 'package:supa_ledger/widgets/chartofaccounts/table/normal_field_container.dart';
import 'package:supa_ledger/widgets/chartofaccounts/status_widget.dart';
import 'package:supa_ledger/widgets/chartofaccounts/table/table_header.dart';

class AccountBalanceTable extends StatelessWidget {
  final List<LedgerAccount> accountsData;
  final String subType;
  final String normal;
  final String sixthTitle;

  const AccountBalanceTable({
    super.key,
    required this.accountsData,
    required this.subType,
    required this.normal,
    required this.sixthTitle,
  });

  static const Color borderColor = Color(0xFFC5C8D0);

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SizedBox(
        width: 1500,
        child: Table(
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          border: const TableBorder(
            horizontalInside: BorderSide(color: borderColor, width: 0.8),
            top: BorderSide(color: borderColor),
            bottom: BorderSide(color: borderColor),
          ),
          columnWidths: const {
            0: FixedColumnWidth(95),
            1: FixedColumnWidth(365),
            2: FixedColumnWidth(235),
            3: FixedColumnWidth(190),
            4: FixedColumnWidth(250),
            5: FixedColumnWidth(250),
            6: FixedColumnWidth(115),
          },
          children: [
            // Table header
            TableRow(
              decoration: const BoxDecoration(color: Colors.white),
              children: [
                TableHeader(text: 'CODE'),
                TableHeader(text: 'ACCOUNT NAME'),
                TableHeader(text: 'SUBCATEGORY'),
                TableHeader(text: 'NORMAL'),
                TableHeader(text: 'OPENING BALANCE (KES)'),
                TableHeader(text: sixthTitle),
                TableHeader(text: 'ACTIONS'),
              ],
            ),

            // Account rows
            ...accountsData.map(
              (account) => TableRow(
                decoration: const BoxDecoration(color: Colors.white),
                children: [
                  CustomTableCell(
                    child: Text(
                      account.accountCode.toString(),
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  CustomTableCell(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          account.name,
                          style: textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(account.description, style: textTheme.bodyMedium),
                      ],
                    ),
                  ),
                  CustomTableCell(
                    child: Text(subType, style: textTheme.bodyMedium),
                  ),
                  CustomTableCell(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: NormalFieldContainer(normal: normal),
                    ),
                  ),
                  CustomTableCell(
                    child: BalanceField(
                      initialValue: account.openingBalanceCents.toDouble(),
                    ),
                  ),
                  CustomTableCell(
                    child: Center(
                      child: StatusWidget(
                        type: account.syncStatus,
                        text: account.syncStatus,
                      ),
                    ),
                  ),
                  CustomTableCell(
                    child: Consumer<ChartsOfAccountsViewModel>(
                      builder: (context, provider, child) {
                        return Row(
                          children: [
                            IconButton(
                              tooltip: 'Edit account',
                              onPressed: () {},
                              icon: const Icon(
                                Icons.edit_outlined,
                                size: 19,
                                color: Color(0xFF344054),
                              ),
                            ),
                            const SizedBox(width: 10),
                            IconButton(
                              tooltip: 'Delete account',
                              onPressed: () {
                                provider.deleteAccount(account.id!);
                              },
                              icon: const Icon(
                                Icons.delete_outline,
                                size: 19,
                                color: Colors.red,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
