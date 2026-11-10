import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:supa_ledger/widgets/chartofaccounts/table/table_header.dart';
import 'package:supa_ledger/widgets/journalentry/table_checkbox.dart';
import 'package:supa_ledger/widgets/toast.dart';

class ParsedTransactionsTable extends StatefulWidget {
  const ParsedTransactionsTable({super.key});
  static const Color borderColor = Color(0xFFC5C8D0);

  @override
  State<ParsedTransactionsTable> createState() =>
      _ParsedTransactionsTableState();
}

class _ParsedTransactionsTableState extends State<ParsedTransactionsTable> {
  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final onSurfaceColor = Color.fromARGB(255, 248, 249, 255);
    final color = ColorScheme.of(context).surface;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey, width: 0.5),
            borderRadius: BorderRadius.circular(2),
          ),
          width: 1360,
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(width: 1, color: Colors.grey),
                  ),
                  color: Colors.white,
                ),
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: Row(
                  children: [
                    Text(
                      "Stage B: Parsed M-Pesa Review Table",
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(width: 20),
                    Card(
                      child: Text(
                        "Showing 6 of 94",
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              ),
              Table(
                defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                border: const TableBorder(
                  horizontalInside: BorderSide(
                    color: ParsedTransactionsTable.borderColor,
                    width: 0.8,
                  ),
                  top: BorderSide(color: ParsedTransactionsTable.borderColor),
                  bottom: BorderSide(color: ParsedTransactionsTable.borderColor),
                ),
                columnWidths: const {
                  0: FixedColumnWidth(50),
                  1: FixedColumnWidth(100),
                  2: FixedColumnWidth(150),
                  3: FixedColumnWidth(100),
                  4: FixedColumnWidth(80),
                  5: FixedColumnWidth(100),
                  6: FixedColumnWidth(100),
                  7: FixedColumnWidth(100),
                  8: FixedColumnWidth(100),
                },
                children: [
                  // Table header
                  TableRow(
                    decoration: BoxDecoration(color: color),
                    children: [
                      TableCheckbox(isChecked: true),
                      TableHeader(text: 'RECEIPT NUMBER'),
                      TableHeader(text: 'COMPLETION TIME'),
                      TableHeader(text: 'DETAILS/ NARRATIVE'),
                      TableHeader(text: 'STATUS'),
                      TableHeader(text: 'PAID IN'),
                      TableHeader(text: 'WITHDRAWN'),
                      TableHeader(text: 'RUNNING BALANCE'),
                      TableHeader(text: 'SUGGESTED GL MAPPING'),
                    ],
                  ),
      
                  // Account rows
                  TableRow(
                    decoration: const BoxDecoration(color: Colors.white),
                    children: [
                      CustomTableCell(
                        child: Checkbox(value: false, onChanged: (bool? val) {}),
                      ),
                      CustomTableCell(
                        child: Row(
                          children: [
                            Card(
                              child: Text(
                                "GQKDN6JS8D",
                                style: theme.textTheme.bodySmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(width: 5),
                            IconButton(
                              onPressed: () async {
                                await Clipboard.setData(
                                  ClipboardData(text: "text"),
                                );
      
                                toast(context, text: 'Copied to Clipboard!');
                              },
                              icon: Icon(Icons.copy_outlined, size: 16),
                              padding: EdgeInsets.zero,
                            ),
                          ],
                        ),
                      ),
                      CustomTableCell(
                        child: Text(
                          DateFormat(
                            'yyyy-MM-dd HH:mm:ss v',
                          ).format(DateTime.now()),
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                      CustomTableCell(
                        child: Text(
                          "Customer transfer from Grace Wambui MSISDN: +254714***",
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                      CustomTableCell(
                        child: Card(
                          color: Color.fromARGB(255, 236, 253, 245),
                          shape: RoundedRectangleBorder(
                            side: BorderSide(
                              color: theme.colorScheme.secondary,
                              width: 1,
                            ),
                            borderRadius: BorderRadiusGeometry.circular(2),
                          ),
                          child: Text(
                            "Completed",
                            style: theme.textTheme.bodySmall,
                          ),
                        ),
                      ),
                      CustomTableCell(
                        child: Text(
                          "KES 18,200.00",
                          textAlign: TextAlign.right,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.secondary,
                          ),
                        ),
                      ),
                      CustomTableCell(
                        child: Text(
                          "-",
                          textAlign: TextAlign.right,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.error,
                          ),
                        ),
                      ),
                      CustomTableCell(
                        child: Text(
                          "KES 248,310.50",
                          textAlign: TextAlign.right,
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                      CustomTableCell(
                        child: Card(
                          child: Text("1010", style: theme.textTheme.bodySmall),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                color: theme.colorScheme.surface,
                padding: const EdgeInsets.all(8),
                height: 50,
                child: Row(
                  children: [
                    Text(
                      "5 rows selected for automated journalizing",
                      style: theme.textTheme.bodySmall,
                    ),
                    const SizedBox(width: 10),
                    VerticalDivider(),
                    Text.rich(
                      TextSpan(
                        text: "Net Batch Volume: ",
                        children: [
                          TextSpan(
                            text: "KES 62,335.00",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      style: theme.textTheme.bodySmall,
                    ),
      
                    const Spacer(),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.chevron_left, size: 16),
                      style: IconButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(2),
                        ),
                      ),
                    ),
                    Card(
                      color: onSurfaceColor,
                      child: Text(
                        "Page 1 of 16",
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.chevron_right, size: 16),
                      style: IconButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(2),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
