
import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/journalentry/pdf_password_and_action.dart';
import 'package:supa_ledger/widgets/journalentry/pdf_selector_box.dart';
import 'package:supa_ledger/widgets/journalentry/pdf_selector_header.dart';

class PdfStatementSelector extends StatefulWidget {
  const PdfStatementSelector({super.key});

  @override
  State<PdfStatementSelector> createState() =>
      _PdfStatementSelectorState();
}

class _PdfStatementSelectorState extends State<PdfStatementSelector> {


  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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

          _buildExtractionSummary(theme),
        ],
      ),
    );
  }
// EXTRACTION SUMMARY

  Widget _buildExtractionSummary(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFEEF3FF),
        border: Border.all(
          color: const Color(0xFFC9D0DF),
        ),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 10,
            children: [
              _buildMetric(
                theme,
                label: 'Transactions Extracted',
                value: '94',
                icon: Icons.circle,
                iconColor: Colors.green.shade800,
              ),

              _buildSeparator(),

              _buildMetric(
                theme,
                label: 'Total Inflow:',
                value: '+ KES 482,930.00',
                valueColor: Colors.green.shade800,
              ),

              _buildSeparator(),

              _buildMetric(
                theme,
                label: 'Total Outflow:',
                value: '- KES 124,500.00',
                valueColor: Colors.red.shade700,
              ),

              _buildSeparator(),

              _buildMetric(
                theme,
                label: '0 Parse Errors',
                icon: Icons.verified_user_outlined,
                iconColor: Colors.green.shade800,
              ),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              Text(
                'Statement Range:',
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 11,
                ),
              ),

              const SizedBox(width: 10),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: Colors.grey.shade300,
                  ),
                ),
                child: Text(
                  '01 Nov 2024 - 24 Nov 2024',
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetric(
    ThemeData theme, {
    required String label,
    String? value,
    Color? valueColor,
    IconData? icon,
    Color? iconColor,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Icon(
            icon,
            size: 11,
            color: iconColor,
          ),
          const SizedBox(width: 5),
        ],

        Text(
          '$label ',
          style: theme.textTheme.bodySmall?.copyWith(
            fontSize: 10,
          ),
        ),

        if (value != null)
          Text(
            value,
            style: theme.textTheme.bodySmall?.copyWith(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: valueColor,
            ),
          ),
      ],
    );
  }

  Widget _buildSeparator() {
    return Container(
      width: 1,
      height: 17,
      color: const Color(0xFFD3D9E5),
    );
  }
}
