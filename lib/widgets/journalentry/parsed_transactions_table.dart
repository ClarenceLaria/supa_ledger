import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:supa_ledger/features/mpesa_statement/presentation/view_models/mpesa_import_view_model.dart';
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

    return Consumer<MpesaImportViewModel>(
      builder: (context, provider, child) {
        final transactions = provider.paginatedReviewTransactions;
        print(transactions);
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey, width: 0.5),
              borderRadius: BorderRadius.circular(2),
            ),
            width: 1170,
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
                      Container(
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(2),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 3,
                        ),
                        child: Text(
                          "Showing 6 of ${provider.transactionCount}",
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                    ],
                  ),
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Table(
                    defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                    border: const TableBorder(
                      horizontalInside: BorderSide(
                        color: ParsedTransactionsTable.borderColor,
                        width: 0.8,
                      ),
                      top: BorderSide(color: ParsedTransactionsTable.borderColor),
                      bottom: BorderSide(
                        color: ParsedTransactionsTable.borderColor,
                      ),
                    ),
                    columnWidths: const {
                      0: FixedColumnWidth(30),
                      1: FixedColumnWidth(160),
                      2: FixedColumnWidth(130),
                      3: FixedColumnWidth(150),
                      4: FixedColumnWidth(100),
                      5: FixedColumnWidth(150),
                      6: FixedColumnWidth(150),
                      7: FixedColumnWidth(150),
                      8: FixedColumnWidth(150),
                    },
                    children: [
                      // Table header
                      TableRow(
                        decoration: BoxDecoration(color: color),
                        children: [
                          TableCheckbox(isChecked: true),
                          TableHeader(text: 'RECEIPT NUMBER'),
                          TableHeader(text: 'COMPLETION TIME'),
                          TableHeader(text: 'DETAILS/ NARRATIVE', maxLines: 2),
                          TableHeader(text: 'STATUS'),
                          TableHeader(text: 'PAID IN', textAlign: TextAlign.right),
                          TableHeader(text: 'WITHDRAWN', textAlign: TextAlign.right),
                          TableHeader(text: 'RUNNING BALANCE',maxLines: 2,textAlign: TextAlign.right,),
                          TableHeader(text: 'SUGGESTED GL MAPPING',maxLines: 2,textAlign: TextAlign.end,),
                        ],
                      ),
        
                      ...transactions.map(
                        (transaction) => TableRow(
                          decoration: const BoxDecoration(color: Colors.white),
                          children: [
                            CustomTableCell(
                              child: Checkbox(
                                value: false,
                                onChanged: (bool? val) {},
                              ),
                            ),
                            CustomTableCell(
                              child: Row(
                                children: [
                                  Container(
                                  decoration: BoxDecoration(
                                    color: color,
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 4,
                                    vertical: 2,
                                  ),
                                    child: Text(
                                      transaction.receiptNumber,
                                      style: theme.textTheme.bodySmall?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  IconButton(
                                    onPressed: () async {
                                      await Clipboard.setData(
                                        ClipboardData(text: transaction.receiptNumber),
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
                                '${DateFormat(
                                  'yyyy-MM-dd HH:mm:ss v',
                                ).format(transaction.completionTime)} ${DateTime.now().timeZoneName}',
                                style: theme.textTheme.bodySmall,
                              ),
                            ),
                            CustomTableCell(
                              child: Text(
                                transaction.details,
                                style: theme.textTheme.bodySmall,
                              ),
                            ),
                            Align(
                              alignment: AlignmentGeometry.centerStart,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Color.fromARGB(255, 236, 253, 245),
                                  borderRadius: BorderRadius.circular(2),
                                  border: Border.all(
                                    color: theme.colorScheme.secondary,
                                  ),
                                ),
                                width: 80,
                                padding: EdgeInsets.symmetric(
                                  horizontal: 4,
                                  vertical: 2,
                                ),
                                child: Text(
                                  transaction.transactionStatus,
                                  style: theme.textTheme.bodySmall,
                                ),
                              ),
                            ),
                            CustomTableCell(
                              child: Text(
                                transaction.paidInAmount == 0 ? '-' : transaction.paidInAmount.toString(),
                                textAlign: TextAlign.right,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.secondary,
                                  fontWeight: FontWeight.w500
                                ),
                              ),
                            ),
                            CustomTableCell(
                              child: Text(
                                transaction.withdrawnAmount == 0 ? "-" : transaction.withdrawnAmount.toString(),
                                textAlign: TextAlign.right,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.colorScheme.error,
                                  fontWeight: FontWeight.w500
                                ),
                              ),
                            ),
                            CustomTableCell(
                              child: Text(
                                transaction.balanceAmount.toString(),
                                textAlign: TextAlign.right,
                                style: theme.textTheme.bodySmall?.copyWith(
                                  fontWeight: FontWeight.w500
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10.0),
                              child: Align(
                                alignment: AlignmentGeometry.centerEnd,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: color,
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                  width: 60,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 4,
                                    vertical: 2,
                                  ),
                                  child: Text(
                                    "1010",
                                    textAlign: TextAlign.center,
                                    style: theme.textTheme.bodySmall,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                Container(
                  color: color,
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
                              text: provider.totalPaidIn.toStringAsFixed(2),
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        style: theme.textTheme.bodySmall,
                      ),
        
                      const Spacer(),
                      IconButton(
                        tooltip: "Previous Page",
                        onPressed: provider.currentPage - 1 == 0 ? null : provider.previousPage,
                        icon: Icon(Icons.chevron_left, size: 16),
                        style: IconButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(2),
                            side: BorderSide(color: Colors.grey)
                          ),
                        ),
                      ),
                      const SizedBox(width: 10,),
                      Container(
                        color: onSurfaceColor,
                        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        child: Text(
                          "Page ${provider.currentPage} of ${provider.totalPages}",
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                      const SizedBox(width: 10,),
                      IconButton(
                        tooltip: "Next Page",
                        onPressed:provider.currentPage + 1 > provider.totalPages ? null : () {provider.nextPage(provider.currentPage + 1);},
                        icon: Icon(Icons.chevron_right, size: 16),
                        style: IconButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(2),
                            side: BorderSide(color: Colors.grey)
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
    );
  }
}
