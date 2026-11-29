import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:supa_ledger/features/accounts/domain/ledger_account.dart';
import 'package:supa_ledger/features/mpesa_statement/presentation/models/mpesa_review_item.dart';

class DoubleEntryPreview extends StatelessWidget {
  final MpesaReviewItem transaction;
  final Map<String, int?> selectedAccounts;
  final List<LedgerAccount> accounts;
  final LedgerAccount globalAccount;

  const DoubleEntryPreview({
    super.key,
    required this.transaction,
    required this.accounts,
    required this.selectedAccounts,    
    required this.globalAccount,    
  });

  @override
  Widget build(BuildContext context) {
    final classification = selectedAccounts[transaction.id];

    if (classification == null) {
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

    final account = accounts.where((acc) => acc.id == classification).first;
    final amount = transaction.amount;
    final isInflow = transaction.isMoneyReceived;

    final debitAccount = isInflow
        ? '${globalAccount.accountCode} ${globalAccount.name}'
        : '${account.accountCode} ${account.name}';

    final creditAccount = isInflow
        ? '${account.accountCode} ${account.name}'
        : '${globalAccount.accountCode} ${globalAccount.name}';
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

  String _formatCurrency(double amount) {
    return NumberFormat.currency(
      symbol: 'KES ',
      decimalDigits: 2,
    ).format(amount);
  }
}