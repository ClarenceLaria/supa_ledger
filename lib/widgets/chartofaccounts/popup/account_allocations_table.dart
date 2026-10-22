import 'package:flutter/material.dart';
import 'package:supa_ledger/data/account_data.dart';
import 'package:supa_ledger/widgets/buttons.dart';
import 'package:supa_ledger/widgets/chartofaccounts/table/table_header.dart';
import 'package:supa_ledger/widgets/filterable_dropdown.dart';
import 'package:supa_ledger/widgets/text_field_widget.dart';

class AccountAllocationsTable extends StatefulWidget {
  const AccountAllocationsTable({super.key});
  static const Color borderColor = Color(0xFFC5C8D0);

  @override
  State<AccountAllocationsTable> createState() =>
      _AccountAllocationsTableState();
}

class _AccountAllocationsTableState extends State<AccountAllocationsTable> {
  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final onSurfaceColor = Color.fromARGB(255, 248, 249, 255);
    final color = ColorScheme.of(context).surface;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey, width: 0.5),
          borderRadius: BorderRadius.circular(2)
        ),
        width: 1160,
        child: Column(
          children: [
            Table(
              defaultVerticalAlignment: TableCellVerticalAlignment.middle,
              border: const TableBorder(
                horizontalInside: BorderSide(
                  color: AccountAllocationsTable.borderColor,
                  width: 0.8,
                ),
                top: BorderSide(color: AccountAllocationsTable.borderColor),
                bottom: BorderSide(color: AccountAllocationsTable.borderColor),
              ),
              columnWidths: const {
                0: FixedColumnWidth(50),
                1: FixedColumnWidth(400),
                2: FixedColumnWidth(250),
                3: FixedColumnWidth(200),
                4: FixedColumnWidth(200),
                5: FixedColumnWidth(60),
              },
              children: [
                // Table header
                TableRow(
                  decoration: BoxDecoration(color: color),
                  children: [
                    TableHeader(text: '#'),
                    TableHeader(text: 'ACCOUNT CODE & NAME'),
                    TableHeader(text: 'DESCRIPTION/ LINE MEMO'),
                    TableHeader(text: 'DEBIT (DR) KES'),
                    TableHeader(text: 'CREDIT (CR) KES'),
                    TableHeader(text: 'ACT'),
                  ],
                ),

                // Account rows
                TableRow(
                  decoration: const BoxDecoration(color: Colors.white),
                  children: [
                    CustomTableCell(
                      child: Text(
                        "01",
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    CustomTableCell(
                      child: FilterableDropdown(
                        selectedValue: selectedValue,
                        onSelected: (String? value) {
                          setState(() {
                            selectedValue = value;
                          });
                        },
                        data: accounts,
                      ),
                    ),
                    CustomTableCell(
                      child: TextFieldWidget(
                        hintText: "Paid for inventory",
                        fieldHeight: 30,
                      ),
                    ),
                    CustomTableCell(
                      child: TextFieldWidget(
                        hintText: "0.00",
                        align: TextAlign.right,
                        color: onSurfaceColor,
                        fieldHeight: 30,
                      ),
                    ),
                    CustomTableCell(
                      child: TextFieldWidget(
                        hintText: "0.00",
                        align: TextAlign.right,
                        color: onSurfaceColor,
                        fieldHeight: 30,
                      ),
                    ),
                    CustomTableCell(
                      child: IconButton(
                        tooltip: 'Delete entry',
                        onPressed: () {},
                        padding: EdgeInsets.zero,
                        icon: const Icon(
                          Icons.delete_outline,
                          size: 19,
                          color: Color(0xFF344054),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Container(
              color: theme.colorScheme.surface,
              padding: const EdgeInsets.all(8),
              child: Row(
                children: [
                  CustomOutlinedButton(
                    btnText: "Add Account Line (Alt + L)",
                    icon: Icons.add_circle_outline,
                  ),
                  const Spacer(),
                  Text("Tab: Move next cell", style: theme.textTheme.bodySmall),
                  const SizedBox(width: 10),
                  Text("·", style: theme.textTheme.bodySmall),
                  const SizedBox(width: 10),
                  Text("F4: Duplicate row", style: theme.textTheme.bodySmall),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
