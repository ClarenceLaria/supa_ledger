import 'package:flutter/material.dart';
import 'package:supa_ledger/data/account_data.dart';
import 'package:supa_ledger/widgets/chartofaccounts/table/table_header.dart';
import 'package:supa_ledger/widgets/filterable_dropdown.dart';

class AccountAllocationsTable extends StatefulWidget {
  const AccountAllocationsTable({super.key});
  static const Color borderColor = Color(0xFFC5C8D0);

  @override
  State<AccountAllocationsTable> createState() => _AccountAllocationsTableState();
}

class _AccountAllocationsTableState extends State<AccountAllocationsTable> {
  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SizedBox(
      width: 1500,
      child: Table(
        defaultVerticalAlignment: TableCellVerticalAlignment.middle,
        border: const TableBorder(
          horizontalInside: BorderSide(color: AccountAllocationsTable.borderColor, width: 0.8),
          top: BorderSide(color: AccountAllocationsTable.borderColor),
          bottom: BorderSide(color: AccountAllocationsTable.borderColor),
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
            decoration: const BoxDecoration(color: Colors.white),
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
                  child: FilterableDropdown(selectedValue: selectedValue!, onSelected: (String? value) {}, data: accounts)
                ),
                CustomTableCell(
                  child: Text("", style: textTheme.bodyMedium),
                ),
                CustomTableCell(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Center(),
                  ),
                ),
                CustomTableCell(
                  child: Center(),
                ),
                CustomTableCell(
                  child: IconButton(
                    tooltip: 'Edit account',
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
        ],
      ),
    );
  }
}
