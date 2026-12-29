
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supa_ledger/features/accounting_period/domain/accounting_period.dart';
import 'package:supa_ledger/features/accounting_period/presentation/accounting_period_form.dart';
import 'package:supa_ledger/widgets/accounting_period_popup/period_creation/custom_date_range.dart';
import 'package:supa_ledger/widgets/accounting_period_popup/period_creation/fiscal_year_details.dart';
import 'package:supa_ledger/widgets/accounting_period_popup/period_creation/period_naming_settings.dart';
import 'package:supa_ledger/widgets/accounting_period_popup/period_creation/period_preview_panel.dart';

class BulkFiscalPeriodTab extends StatefulWidget {
  final ValueChanged<List<AccountingPeriodTable>>? onGenerate;

  const BulkFiscalPeriodTab({
    super.key,
    this.onGenerate,
  });

  @override
  State<BulkFiscalPeriodTab> createState() =>
      _BulkFiscalPeriodTabState();
}

class _BulkFiscalPeriodTabState
    extends State<BulkFiscalPeriodTab> {
  TextEditingController yearController = TextEditingController(text: 'FY2026');
  TextEditingController prefixController = TextEditingController(text: 'FY2026-M');

  @override
  void dispose() {
    yearController.dispose();
    prefixController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Consumer<AccountingPeriodViewModel>(
      builder: (context, provider, child) {
        if(provider.fyCode != null && provider.codePrefix != null) {
          yearController.text = provider.fyCode!;
          prefixController.text = provider.codePrefix!;
        }
        return LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 850;
        
            final form = Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(2),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FiscalYearDetails(
                    controller: yearController,
                    startDate: provider.fiscalStart,
                    onDateChanged: (date) => provider.setFiscalStart(date)
                  ),
                  const SizedBox(height: 4),
                  PeriodFrequencySelector(
                    selected: provider.frequency,
                    onChanged: (value) => provider.generatePeriods(value),
                  ),
                  if (provider.frequency == PeriodFrequency.customDateSpan) ...[
                    const SizedBox(height: 4),
                    CustomDateRange(
                      startDate: provider.customStart,
                      endDate: provider.customEnd,
                      onStartChanged: (date) => provider.setCustomStart(date),
                      onEndChanged: (date) => provider.setCustomEnd(date),
                    ),
                  ],
                  const SizedBox(height: 12),
                  PeriodNamingSettings(
                    controller: prefixController,
                    autoOpen: provider.autoOpenFirst,
                    onAutoOpenChanged: (value) => provider.setAutoOpen(value)
                  ),
                  const SizedBox(height:20),
                  // FilledButton.icon(
                  //   onPressed: () => widget.onGenerate?.call(periods),
                  //   icon: const Icon(Icons.calendar_month),
                  //   label: const Text('Generate Full Fiscal Year'),
                  // ),
                ],
              ),
            );
        
            return SizedBox(
              child: wide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 6, child: form),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 4,
                          child: PeriodPreviewPanel(periods: provider.accountingPeriod!),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        form,
                        const SizedBox(height: 12),
                        PeriodPreviewPanel(periods: provider.accountingPeriod!),
                      ],
                    ),
            );
          },
        );
      }
    );
  }
}
