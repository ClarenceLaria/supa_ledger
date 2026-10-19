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
    final textTheme = Theme.of(context).textTheme;
    final color = ColorScheme.of(context).surface;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SizedBox(
        width: 1000,
        child: Table(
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
            0: FixedColumnWidth(95),
            1: FixedColumnWidth(250),
            2: FixedColumnWidth(200),
            3: FixedColumnWidth(180),
            4: FixedColumnWidth(180),
            5: FixedColumnWidth(95),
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
                    style: textTheme.bodyMedium?.copyWith(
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
                  child: TextFieldWidget(hintText: "Paid for inventory"),
                ),
                CustomTableCell(
                  child: TextFieldWidget(
                    hintText: "0.00",
                    align: TextAlign.right,
                    color: color,
                  ),
                ),
                CustomTableCell(
                  child: TextFieldWidget(
                    hintText: "0.00",
                    align: TextAlign.right,
                    color: color,
                  ),
                ),
                CustomTableCell(
                  child: IconButton(
                    tooltip: 'Delete entry',
                    onPressed: () {},
                    icon: const Icon(
                      Icons.delete_outline,
                      size: 19,
                      color: Color(0xFF344054),
                    ),
                  ),
                ),
              ],
            ),
            TableRow(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: CustomOutlinedButton(
                    btnText: "Add Account Line (Alt + L)",
                    icon: Icons.add_circle_outline,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text("Tab: Move next cell", style: textTheme.bodySmall),
                      const SizedBox(width: 10),
                      Text("·", style: textTheme.bodySmall),
                      const SizedBox(width: 10),
                      Text("F4: Duplicate row", style: textTheme.bodySmall),
                    ],
                  ),
                ),
                const SizedBox.shrink(),
                const SizedBox.shrink(),
                const SizedBox.shrink(),
                const SizedBox.shrink(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
