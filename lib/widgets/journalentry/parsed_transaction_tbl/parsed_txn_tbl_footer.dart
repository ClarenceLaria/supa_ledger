import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:supa_ledger/features/mpesa_statement/presentation/view_models/mpesa_import_view_model.dart';

class ParsedTxnTblFooter extends StatelessWidget {
  final MpesaImportViewModel vm;
  final int readyCount;

  const ParsedTxnTblFooter({
    super.key,
    required this.vm,
    required this.readyCount
  });

  @override
  Widget build(BuildContext context) {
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
  String _formatCurrency(double amount) {
    return NumberFormat.currency(
      symbol: 'KES ',
      decimalDigits: 2,
    ).format(amount);
  }
}