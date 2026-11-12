import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/journalentry/parsed_transactions_table.dart';
import 'package:supa_ledger/widgets/journalentry/pdf_statement_selector.dart';

class PdfExtractionTab extends StatelessWidget {
  const PdfExtractionTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: const PdfStatementSelector(),
          ),
          const ParsedTransactionsTable(),
        ],
      ),
    );
  }
}