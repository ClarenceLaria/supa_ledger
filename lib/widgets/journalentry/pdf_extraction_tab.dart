import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/journalentry/parsed_transactions_table.dart';

class PdfExtractionTab extends StatelessWidget {
  const PdfExtractionTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Column(
        children: [
          const ParsedTransactionsTable(),
        ],
      ),
    );
  }
}