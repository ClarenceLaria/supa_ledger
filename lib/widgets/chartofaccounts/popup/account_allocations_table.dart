import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/chartofaccounts/table/table_header.dart';

class AccountAllocationsTable extends StatelessWidget {
  const AccountAllocationsTable({super.key});
  static const Color borderColor = Color(0xFFC5C8D0);

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SizedBox(
      width: 1500,
      child: Table(
        defaultVerticalAlignment: TableCellVerticalAlignment.middle,
        border: const TableBorder(
          horizontalInside: BorderSide(color: borderColor, width: 0.8),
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
                    "",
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
                        "",
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text("", style: textTheme.bodyMedium),
                    ],
                  ),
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
