import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/journalentry/metric_indicator.dart';

class ExtractionSummary extends StatelessWidget {
  const ExtractionSummary({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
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
              MetricIndicator(
                label: 'Transactions Extracted',
                value: '94',
                icon: Icons.circle,
                iconColor: Colors.green.shade800,
              ),

              _buildSeparator(),

              MetricIndicator(
                label: 'Total Inflow:',
                value: '+ KES 482,930.00',
                valueColor: Colors.green.shade800,
              ),

              _buildSeparator(),

              MetricIndicator(
                label: 'Total Outflow:',
                value: '- KES 124,500.00',
                valueColor: Colors.red.shade700,
              ),

              _buildSeparator(),

              MetricIndicator(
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
  Widget _buildSeparator() {
    return Container(
      width: 1,
      height: 17,
      color: const Color(0xFFD3D9E5),
    );
  }
}