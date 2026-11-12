
import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/journalentry/extraction_summary.dart';
import 'package:supa_ledger/widgets/journalentry/pdf_password_and_action.dart';
import 'package:supa_ledger/widgets/journalentry/pdf_selector_box.dart';
import 'package:supa_ledger/widgets/journalentry/pdf_selector_header.dart';

class PdfStatementSelector extends StatelessWidget {
  const PdfStatementSelector({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFD1D5E0)),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PdfSelectorHeader(),

          const SizedBox(height: 16),

          Divider(
            height: 1,
            color: Colors.grey.shade300,
          ),

          const SizedBox(height: 16),

          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth < 620) {
                return Column(
                  children: [
                    SizedBox(
                      height: 190,
                      child: PdfSelectorBox(),
                    ),
                    const SizedBox(height: 16),
                    PdfPasswordAndAction(),
                  ],
                );
              }

              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: SizedBox(
                      height: 190,
                      child: PdfSelectorBox(),
                    ),
                  ),

                  const SizedBox(width: 20),

                  Expanded(
                    flex: 3,
                    child: PdfPasswordAndAction(),
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 16),
          ExtractionSummary(),
        ],
      ),
    );
  }
}
