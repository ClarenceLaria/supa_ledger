import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:supa_ledger/features/mpesa_statement/presentation/view_models/mpesa_import_view_model.dart';
import 'package:supa_ledger/widgets/journalentry/metric_indicator.dart';

class ExtractionSummary extends StatelessWidget {
  const ExtractionSummary({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Consumer<MpesaImportViewModel>(
      builder: (context, provider, child) {
        return provider.transactions.isNotEmpty ? Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 12,
          ),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            border: Border.all(
              color: Colors.grey,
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
                    value: provider.transactionCount.toString(),
                    icon: Icons.circle,
                    iconColor: Colors.green.shade800,
                  ),
        
                  _buildSeparator(),
        
                  MetricIndicator(
                    label: 'Total Inflow:',
                    value: provider.totalPaidIn.toStringAsFixed(2),
                    valueColor: Colors.green.shade800,
                  ),
        
                  _buildSeparator(),
        
                  MetricIndicator(
                    label: 'Total Outflow:',
                    value: provider.totalWithdrawn.toStringAsFixed(2),
                    valueColor: Colors.red.shade700,
                  ),
        
                  _buildSeparator(),
        
                  MetricIndicator(
                    label: provider.errorMessage == null ? '0 Parse Errors' : 'Parse Error',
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
                      '${DateFormat('dd MMM yyyy').format(provider.startingDate)} - ${DateFormat('dd MMM yyyy').format(provider.endDate)}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontSize: 10,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ) : SizedBox.shrink();
      }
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