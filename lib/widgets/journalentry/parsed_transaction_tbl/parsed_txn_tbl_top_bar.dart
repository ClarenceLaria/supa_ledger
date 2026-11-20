import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:supa_ledger/features/mpesa_statement/presentation/models/mpesa_review_item.dart';
import 'package:supa_ledger/features/mpesa_statement/presentation/view_models/mpesa_import_view_model.dart';
import 'package:supa_ledger/widgets/journalentry/parsed_transaction_tbl/selected_ids_stats_shower.dart';
import 'package:supa_ledger/widgets/journalentry/parsed_transaction_tbl/showing_counter.dart';

class ParsedTxnTblTopBar extends StatelessWidget {
  final MpesaImportViewModel vm;
  final List<MpesaReviewItem> selectedTransactions;
  final int readyCount;
  final ColorScheme colors;
  final Set<String> selectedIds;
  final Future<void> Function(List<MpesaReviewItem>)? onSaveReady;
  final Future<void> Function(List<MpesaReviewItem>)? onConsolidate;
  final Map<String, String>? classifications;

  const ParsedTxnTblTopBar({
    super.key,
    required this.vm,
    required this.colors,
    required this.readyCount,
    required this.selectedTransactions,
    required this.selectedIds,
    this.onSaveReady,
    this.onConsolidate,
    this.classifications,
  });

  @override
  Widget build(BuildContext context) {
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

          if (selectedIds.isNotEmpty)
            SelectedIdsStatsShower(selectedIdsLength: selectedIds.length, selectedIdsAmount: _formatCurrency(selectedIds.fold<double>(
              0,
              (total, id) {
                final transaction = vm.reviewTransactions
                    .where((t) => t.id == id)
                    .firstOrNull;

                return total + (transaction?.amount ?? 0);
              },
            ))),

          OutlinedButton.icon(
            onPressed: readyCount == 0 || onSaveReady == null
                ? null
                : () => onSaveReady!(vm.reviewTransactions.where(
                    (transaction) =>
                        classifications![transaction.id] != null &&
                        classifications![transaction.id] != 'Unclassified',
                  ).toList()),
            icon: const Icon(Icons.check_circle_outline, size: 16),
            label: Text('Save All Ready ($readyCount)'),
          ),

          FilledButton.icon(
            onPressed: selectedTransactions.isEmpty ||
                    onConsolidate == null
                ? null
                : () => onConsolidate!(selectedTransactions),
            icon: const Icon(Icons.link, size: 16),
            label: const Text('Consolidate Selected'),
          ),
        ],
      ),
    );
  }
  String _formatCurrency(double amount) {
    return NumberFormat.currency(
      symbol: 'KES ',
      decimalDigits: 2,
    ).format(amount);
  }
}