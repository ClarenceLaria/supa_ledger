import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:supa_ledger/features/mpesa_statement/presentation/view_models/mpesa_import_view_model.dart';
import 'package:supa_ledger/features/mpesa_statement/presentation/models/mpesa_review_item.dart';
import 'package:supa_ledger/widgets/journalentry/parsed_transaction_tbl/selected_ids_stats_shower.dart';
import 'package:supa_ledger/widgets/journalentry/parsed_transaction_tbl/showing_counter.dart';
import 'package:supa_ledger/widgets/journalentry/table_checkbox.dart';

class ParsedTransactionsTable extends StatefulWidget {
  const ParsedTransactionsTable({
    super.key,
    this.onSaveReady,
    this.onConsolidate,
    this.onInspect,
  });

  final Future<void> Function(List<MpesaReviewItem>)? onSaveReady;
  final Future<void> Function(List<MpesaReviewItem>)? onConsolidate;
  final void Function(MpesaReviewItem)? onInspect;

  @override
  State<ParsedTransactionsTable> createState() =>
      _ParsedTransactionsTableState();
}

class _ParsedTransactionsTableState
    extends State<ParsedTransactionsTable> {
  final Set<String> _selectedIds = {};
  final Map<String, String> _classifications = {};

  static const double _tableWidth = 1500;

  static const Map<String, String> _classificationAccounts = {
    'Sales Revenue (4010)': '4010',
    'Supplier / Stock Purchases': '5010',
    'Operating Expenses': '6010',
    'Owner\'s Drawings (3020)': '3020',
    'Inter-Account Transfer': '1020',
    'Customer Refunds': '4020',
    'Other Income': '4090',
    'Unclassified': '',
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Consumer<MpesaImportViewModel>(
      builder: (context, vm, _) {
        final transactions = vm.paginatedReviewTransactions;
        final allTransactions = vm.reviewTransactions;

        if (allTransactions.isEmpty) {
          return const Center(
            child: Text('No extracted transactions available.'),
          );
        }

        final readyTransactions = allTransactions.where(
          (transaction) =>
              _classifications[transaction.id] != null &&
              _classifications[transaction.id] != 'Unclassified',
        ).toList();

        final selectedTransactions = allTransactions.where(
          (transaction) => _selectedIds.contains(transaction.id),
        ).toList();

        final selectedReadyTransactions = selectedTransactions.where(
          (transaction) =>
              _classifications[transaction.id] != null &&
              _classifications[transaction.id] != 'Unclassified',
        ).toList();

        final allPageSelected = transactions.isNotEmpty &&
            transactions.every(
              (transaction) => _selectedIds.contains(transaction.id),
            );

        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFD0D5DD)),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildToolbar(
                vm: vm,
                selectedTransactions: selectedReadyTransactions,
                readyCount: readyTransactions.length,
                colors: colors,
              ),

              const Divider(height: 1),

              // Scroll horizontally on smaller screens.
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SizedBox(
                  width: _tableWidth,
                  child: Table(
                    columnWidths: const {
                      0: FixedColumnWidth(42),
                      1: FixedColumnWidth(155),
                      2: FixedColumnWidth(220),
                      3: FixedColumnWidth(115),
                      4: FixedColumnWidth(115),
                      5: FixedColumnWidth(220),
                      6: FixedColumnWidth(240),
                      7: FixedColumnWidth(125),
                      8: FixedColumnWidth(140),
                    },
                    border: const TableBorder(
                      horizontalInside: BorderSide(
                        color: Color(0xFFE4E7EC),
                      ),
                    ),
                    defaultVerticalAlignment:
                        TableCellVerticalAlignment.middle,
                    children: [
                      _buildHeaderRow(allPageSelected),
                      ...transactions.map(
                        (transaction) => _buildTransactionRow(
                          transaction,
                          colors,
                          theme,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const Divider(height: 1),

              _buildFooter(
                vm: vm,
                selectedCount: selectedTransactions.length,
                readyCount: readyTransactions.length,
                colors: colors,
              ),
            ],
          ),
        );
      },
    );
  }

  // ---------------------------------------------------------------------------
  // Toolbar
  // ---------------------------------------------------------------------------

  Widget _buildToolbar({
    required MpesaImportViewModel vm,
    required List<MpesaReviewItem> selectedTransactions,
    required int readyCount,
    required ColorScheme colors,
  }) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Wrap(
        spacing: 12,
        runSpacing: 10,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          const SizedBox(
            width: 230,
            child: Text(
              'Stage B: Review & Reconcile Transactions',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),

          ShowingCounter(text:'Showing ${vm.paginatedReviewTransactions.length} '
            'of ${vm.transactionCount}',
          ),

          if (_selectedIds.isNotEmpty)
            SelectedIdsStatsShower(selectedIdsLength: _selectedIds.length, selectedIdsAmount: _formatCurrency(_selectedIds.fold<double>(
              0,
              (total, id) {
                final transaction = vm.reviewTransactions
                    .where((t) => t.id == id)
                    .firstOrNull;

                return total + (transaction?.amount ?? 0);
              },
            ))),

          OutlinedButton.icon(
            onPressed: readyCount == 0 || widget.onSaveReady == null
                ? null
                : () => widget.onSaveReady!(vm.reviewTransactions.where(
                    (transaction) =>
                        _classifications[transaction.id] != null &&
                        _classifications[transaction.id] != 'Unclassified',
                  ).toList()),
            icon: const Icon(Icons.check_circle_outline, size: 16),
            label: Text('Save All Ready ($readyCount)'),
          ),

          FilledButton.icon(
            onPressed: selectedTransactions.isEmpty ||
                    widget.onConsolidate == null
                ? null
                : () => widget.onConsolidate!(selectedTransactions),
            icon: const Icon(Icons.link, size: 16),
            label: const Text('Consolidate Selected'),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Table header
  // ---------------------------------------------------------------------------

  TableRow _buildHeaderRow(bool allSelected) {
    return TableRow(
      decoration: const BoxDecoration(
        color: Color(0xFFF5F7FA),
      ),
      children: [
        TableCheckbox(
          value: allSelected, 
          onChanged: (value) {
            setState(() {
              if (value == true) {
                _selectedIds.addAll(
                  context
                      .read<MpesaImportViewModel>()
                      .paginatedReviewTransactions
                      .map((transaction) => transaction.id),
                );
              } else {
                _selectedIds.removeAll(
                  context
                      .read<MpesaImportViewModel>()
                      .paginatedReviewTransactions
                      .map((transaction) => transaction.id),
                );
              }
            });
          },),
        _headerCell('RECEIPT / TIME'),
        _headerCell('NARRATIVE / PARTY'),
        _headerCell('INFLOW (KES)', align: TextAlign.right),
        _headerCell('OUTFLOW (KES)', align: TextAlign.right),
        _headerCell('ACCOUNTING INTENT / CLASSIFICATION'),
        _headerCell('DOUBLE-ENTRY PREVIEW (DR / CR)'),
        _headerCell('STATUS'),
        _headerCell('ACTION'),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Transaction row
  // ---------------------------------------------------------------------------

  TableRow _buildTransactionRow(
    MpesaReviewItem transaction,
    ColorScheme colors,
    ThemeData theme,
  ) {
    final selected = _selectedIds.contains(transaction.id);
    final classification = _classifications[transaction.id];
    final ready = classification != null &&
        classification != 'Unclassified';

    final missingDescription = transaction.hasMissingDescription;

    return TableRow(
      decoration: BoxDecoration(
        color: selected
            ? colors.primary.withValues(alpha: 0.035)
            : missingDescription
                ? Colors.orange.withValues(alpha: 0.04)
                : Colors.white,
      ),
      children: [
        _bodyCell(
          TableCheckbox(
            value: selected,
            onChanged: (value) {
              setState(() {
                if (value == true) {
                  _selectedIds.add(transaction.id);
                } else {
                  _selectedIds.remove(transaction.id);
                }
              });
            },
          ),
        ),

        // Receipt and date
        _bodyCell(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF2F4F7),
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: Text(
                        transaction.receiptNumber,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Copy receipt number',
                    visualDensity: VisualDensity.compact,
                    iconSize: 15,
                    padding: EdgeInsets.zero,
                    onPressed: () async {
                      await Clipboard.setData(
                        ClipboardData(text: transaction.receiptNumber),
                      );

                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Receipt copied'),
                          ),
                        );
                      }
                    },
                    icon: const Icon(Icons.copy),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                DateFormat('dd MMM HH:mm:ss')
                    .format(transaction.completionTime),
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),

        // Narrative / party
        _bodyCell(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                transaction.details.trim().isEmpty
                    ? 'Description unavailable'
                    : transaction.details,
                style: TextStyle(
                  fontSize: 12,
                  color: missingDescription
                      ? Colors.orange.shade800
                      : null,
                  fontWeight: missingDescription
                      ? FontWeight.w500
                      : FontWeight.normal,
                ),
              ),

              if (transaction.isTillTransaction) ...[
                if (transaction.otherParty?.isNotEmpty == true)
                  Text(
                    'Party: ${transaction.otherParty}',
                    style: theme.textTheme.bodySmall,
                  ),
                if (transaction.transactionType?.isNotEmpty == true)
                  Text(
                    transaction.transactionType!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.primary,
                    ),
                  ),
              ],

              if (missingDescription)
                const Text(
                  'Requires review',
                  style: TextStyle(
                    color: Colors.orange,
                    fontSize: 10,
                  ),
                ),
            ],
          ),
        ),

        // Inflow
        _bodyCell(
          Text(
            transaction.paidInAmount == 0
                ? '-'
                : _formatCurrency(transaction.paidInAmount),
            textAlign: TextAlign.right,
            style: TextStyle(
              color: transaction.paidInAmount > 0
                  ? Colors.green.shade700
                  : null,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        // Outflow
        _bodyCell(
          Text(
            transaction.withdrawnAmount == 0
                ? '-'
                : _formatCurrency(transaction.withdrawnAmount),
            textAlign: TextAlign.right,
            style: TextStyle(
              color: transaction.withdrawnAmount > 0
                  ? Colors.red.shade700
                  : null,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        // Accounting intent
        _bodyCell(
          _classificationDropdown(transaction),
        ),

        // Double-entry preview
        _bodyCell(
          _buildDoubleEntryPreview(transaction),
        ),

        // Status
        _bodyCell(
          _statusBadge(transaction, ready),
        ),

        // Actions
        _bodyCell(
          Wrap(
            spacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              OutlinedButton(
                onPressed: widget.onInspect != null
                    ? () => widget.onInspect!(transaction)
                    : () => _showInspectDialog(transaction),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  minimumSize: Size.zero,
                ),
                child: const Text(
                  'Inspect',
                  style: TextStyle(fontSize: 11),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Classification
  // ---------------------------------------------------------------------------

  Widget _classificationDropdown(MpesaReviewItem transaction) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DropdownButtonFormField<String>(
          initialValue: _classifications[transaction.id],
          isExpanded: true,
          decoration: InputDecoration(
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 8,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          hint: const Text(
            'Select classification',
            style: TextStyle(fontSize: 11),
          ),
          items: _classificationAccounts.keys.map((account) {
            return DropdownMenuItem(
              value: account,
              child: Text(
                account,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11),
              ),
            );
          }).toList(),
          onChanged: (value) {
            setState(() {
              if (value == null || value == 'Unclassified') {
                _classifications.remove(transaction.id);
              } else {
                _classifications[transaction.id] = value;
              }
            });
          },
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Double entry preview
  // ---------------------------------------------------------------------------

  Widget _buildDoubleEntryPreview(MpesaReviewItem transaction) {
    final classification = _classifications[transaction.id];

    if (classification == null || classification == 'Unclassified') {
      return Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.orange.withValues(alpha: 0.06),
          border: Border.all(color: Colors.orange.shade200),
          borderRadius: BorderRadius.circular(4),
        ),
        child: const Text(
          'Select a classification to preview the journal entry.',
          style: TextStyle(
            fontSize: 11,
            color: Colors.orange,
          ),
        ),
      );
    }

    final accountCode = _classificationAccounts[classification]!;
    final amount = transaction.amount;

    final isInflow = transaction.isMoneyReceived;

    final debitAccount = isInflow
        ? '1010 M-Pesa Till'
        : '$accountCode $classification';

    final creditAccount = isInflow
        ? '$accountCode $classification'
        : '1010 M-Pesa Till';

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F5FF),
        border: Border.all(
          color: const Color(0xFFD0DDF8),
        ),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _previewLine(
            'DR',
            debitAccount,
            amount,
          ),
          const SizedBox(height: 5),
          _previewLine(
            'CR',
            creditAccount,
            amount,
          ),
        ],
      ),
    );
  }

  Widget _previewLine(String type, String account, double amount) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 23,
          child: Text(
            type,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 10,
              color: type == 'DR'
                  ? Colors.green.shade700
                  : Colors.blue.shade700,
            ),
          ),
        ),
        Expanded(
          child: Text(
            account,
            style: const TextStyle(fontSize: 10),
          ),
        ),
        Text(
          _formatCurrency(amount),
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Status
  // ---------------------------------------------------------------------------

  Widget _statusBadge(
    MpesaReviewItem transaction,
    bool ready,
  ) {
    final missingDescription = transaction.hasMissingDescription;

    final label = ready
        ? 'Classified'
        : missingDescription
            ? 'Review Required'
            : 'Action Required';

    final color = ready
        ? Colors.green
        : missingDescription
            ? Colors.orange
            : Colors.orange;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        border: Border.all(color: color.withValues(alpha: 0.3)),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          color: color.shade700,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Inspect dialog
  // ---------------------------------------------------------------------------

  void _showInspectDialog(MpesaReviewItem transaction) {
    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Transaction Details'),
          content: SizedBox(
            width: 450,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _detail('Receipt', transaction.receiptNumber),
                _detail(
                  'Date',
                  DateFormat('dd MMM yyyy, HH:mm:ss')
                      .format(transaction.completionTime),
                ),
                _detail('Description', transaction.details),
                _detail(
                  'Transaction Type',
                  transaction.transactionType ?? 'N/A',
                ),
                _detail(
                  'Other Party',
                  transaction.otherParty ?? 'N/A',
                ),
                _detail(
                  'Inflow',
                  _formatCurrency(transaction.paidInAmount),
                ),
                _detail(
                  'Outflow',
                  _formatCurrency(transaction.withdrawnAmount),
                ),
                _detail(
                  'Balance',
                  _formatCurrency(transaction.balanceAmount),
                ),
                _detail(
                  'Status',
                  transaction.transactionStatus,
                ),
                _detail(
                  'Statement',
                  transaction.isTillTransaction
                      ? 'Till Statement'
                      : 'Customer Statement',
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Widget _detail(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Footer
  // ---------------------------------------------------------------------------

  Widget _buildFooter({
    required MpesaImportViewModel vm,
    required int selectedCount,
    required int readyCount,
    required ColorScheme colors,
  }) {
    return Container(
      color: const Color(0xFFF8F9FC),
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 10,
      ),
      child: Wrap(
        spacing: 16,
        runSpacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(
            '$readyCount transactions classified',
            style: const TextStyle(fontSize: 11),
          ),
          const Text('|'),
          Text(
            'Inflow: ${_formatCurrency(vm.totalPaidIn)}',
            style: const TextStyle(
              fontSize: 11,
              color: Colors.green,
            ),
          ),
          Text(
            'Outflow: ${_formatCurrency(vm.totalWithdrawn)}',
            style: const TextStyle(
              fontSize: 11,
              color: Colors.red,
            ),
          ),
          const Text('|'),
          Text(
            'Total transactions: ${vm.transactionCount}',
            style: const TextStyle(fontSize: 11),
          ),
          const SizedBox(width: 10),
          IconButton(
            tooltip: 'Previous page',
            onPressed: vm.currentPage <= 1
                ? null
                : vm.previousPage,
            icon: const Icon(Icons.chevron_left),
          ),
          Text(
            'Page ${vm.currentPage} of ${vm.totalPages}',
            style: const TextStyle(fontSize: 11),
          ),
          IconButton(
            tooltip: 'Next page',
            onPressed: vm.currentPage >= vm.totalPages
                ? null
                : () => vm.nextPage(vm.currentPage + 1),
            icon: const Icon(Icons.chevron_right),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  Widget _headerCell(
    String text, {
    TextAlign align = TextAlign.left,
    Widget? child,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 10,
      ),
      child: child ??
          Text(
            text,
            textAlign: align,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
            ),
          ),
    );
  }

  Widget _bodyCell(Widget child) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 9,
      ),
      child: child,
    );
  }

  String _formatCurrency(double amount) {
    return NumberFormat.currency(
      symbol: 'KES ',
      decimalDigits: 2,
    ).format(amount);
  }
}