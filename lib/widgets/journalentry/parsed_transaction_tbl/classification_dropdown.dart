import 'package:flutter/material.dart';
import 'package:supa_ledger/features/accounts/domain/ledger_account.dart';
import 'package:supa_ledger/features/mpesa_statement/presentation/models/mpesa_review_item.dart';

class ClassificationDropdown extends StatelessWidget {
  final List<LedgerAccount> accounts;
  final Map<String, int?> selectedAccounts;
  final MpesaReviewItem transaction;
  final Function(String? transactionId, int? accountId)? onChanged;

  const ClassificationDropdown({
    super.key, 
    required this.selectedAccounts,
    required this.transaction,
    required this.onChanged,
    required this.accounts,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DropdownButtonFormField<int>(
          initialValue: selectedAccounts[transaction.id],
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
          items: accounts.map((account) {
            return DropdownMenuItem<int>(
              value: account.id,
              child: Text(
                '${account.accountCode} - ${account.name}',
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11),
              ),
            );
          }).toList(),
          onChanged: (accountId) {
            onChanged?.call(transaction.id, accountId);
          },
        ),
      ],
    );
  }
}