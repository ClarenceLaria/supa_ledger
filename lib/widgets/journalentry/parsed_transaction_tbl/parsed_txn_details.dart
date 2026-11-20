import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:supa_ledger/features/mpesa_statement/presentation/models/mpesa_review_item.dart';

class ParsedTxnDetails extends StatelessWidget {
  final String title;
  final String value;

  const ParsedTxnDetails({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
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
}
String _formatCurrency(double amount) {
  return NumberFormat.currency(
    symbol: 'KES ',
    decimalDigits: 2,
  ).format(amount);
}
void showInspectDialog({required BuildContext context, required MpesaReviewItem transaction,}) {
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
                ParsedTxnDetails(title: 'Receipt', value: transaction.receiptNumber),
                ParsedTxnDetails(title: 'Date', value: DateFormat('dd MMM yyyy, HH:mm:ss').format(transaction.completionTime)),
                ParsedTxnDetails(title: 'Description', value: transaction.details),
                ParsedTxnDetails(title: 'Transaction Type', value: transaction.transactionType ?? 'N/A',),
                ParsedTxnDetails(title: 'Other Party', value: transaction.otherParty ?? 'N/A'),
                ParsedTxnDetails(title: 'Inflow', value: _formatCurrency(transaction.paidInAmount)),
                ParsedTxnDetails(title: 'Outflow', value: _formatCurrency(transaction.withdrawnAmount),),
                ParsedTxnDetails(title: "Balance", value: _formatCurrency(transaction.balanceAmount),),
                ParsedTxnDetails(title: "Status", value: transaction.transactionStatus,),
                ParsedTxnDetails(title: "Statement", value: transaction.isTillTransaction ? 'Till Statement' : 'Customer Statement',),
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