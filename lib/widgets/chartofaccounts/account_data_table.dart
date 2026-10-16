
import 'package:flutter/material.dart';
import 'package:supa_ledger/models/account_category.dart';
import 'package:supa_ledger/widgets/chartofaccounts/balance_field.dart';
import 'package:supa_ledger/widgets/chartofaccounts/normal_field_container.dart';
import 'package:supa_ledger/widgets/chartofaccounts/status_widget.dart';

class AccountBalanceTable extends StatelessWidget {
  final List<AccountModel> accountsData;
  final String sixthTitle;

  const AccountBalanceTable({
    super.key,
    required this.accountsData,
    required this.sixthTitle
  });

  static const Color borderColor = Color(0xFFC5C8D0);
  static const Color headerColor = Color(0xFF344054);

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SizedBox(
        width: 1500,
        child: Table(
          defaultVerticalAlignment:
              TableCellVerticalAlignment.middle,
          border: const TableBorder(
            horizontalInside: BorderSide(
              color: borderColor,
              width: 0.8,
            ),
            top: BorderSide(color: borderColor),
            bottom: BorderSide(color: borderColor),
          ),
          columnWidths: const {
            0: FixedColumnWidth(115),
            1: FixedColumnWidth(375),
            2: FixedColumnWidth(235),
            3: FixedColumnWidth(190),
            4: FixedColumnWidth(250),
            5: FixedColumnWidth(240),
            6: FixedColumnWidth(95),
          },
          children: [
            // Table header
            TableRow(
              decoration: const BoxDecoration(
                color: Colors.white,
              ),
              children: [
                _header('CODE'),
                _header('ACCOUNT NAME'),
                _header('SUBCATEGORY'),
                _header('NORMAL'),
                _header('OPENING BALANCE (KES)'),
                _header(sixthTitle),
                _header('ACTIONS'),
              ],
            ),

            // Account rows
            ...accountsData.map(
              (account) => TableRow(
                decoration: const BoxDecoration(
                  color: Colors.white,
                ),
                children: [
                  _cell(
                    Text(
                      account.code,
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  _cell(
                    Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          account.name,
                          style: textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          account.description,
                          style: textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  _cell(
                    Text(
                      account.subcategory,
                      style: textTheme.bodyMedium,
                    ),
                  ),
                  _cell(
                    Align(
                      alignment: Alignment.centerLeft,
                      child: NormalFieldContainer(normal: account.normal,),
                    ),
                  ),
                  _cell(
                    BalanceField(initialValue: account.balance,)
                  ),
                  _cell(
                    Center(
                      child: StatusWidget(
                        type: account.statusType,
                        text: account.status,
                      ),
                    ),
                  ),
                  _cell(
                    IconButton(
                      tooltip: 'Edit account',
                      onPressed: () {},
                      icon: const Icon(
                        Icons.edit_outlined,
                        size: 19,
                        color: Color(0xFF344054),
                      ),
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

  static Widget _header(String text) {
    return Container(
      height: 46,
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Text(
        text,
        maxLines: 1,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.3,
          color: headerColor,
        ),
      ),
    );
  }

  static Widget _cell(Widget child) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 10,
      ),
      child: child,
    );
  }
}