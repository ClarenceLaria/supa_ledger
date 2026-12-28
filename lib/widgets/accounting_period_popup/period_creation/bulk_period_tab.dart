
import 'package:flutter/material.dart';
import 'package:supa_ledger/core/database/tables/accounting_period.dart';
import 'package:supa_ledger/features/accounting_period/domain/accounting_period.dart';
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
  final yearController = TextEditingController(text: 'FY2025');
  final prefixController = TextEditingController(text: 'FY2025-M');

  DateTime fiscalStart = DateTime(2025, 1, 1);
  DateTime customStart = DateTime(2025, 1, 1);
  DateTime customEnd = DateTime(2025, 1, 31);

  PeriodFrequency frequency = PeriodFrequency.monthly;
  bool autoOpenFirst = true;

  @override
  void dispose() {
    yearController.dispose();
    prefixController.dispose();
    super.dispose();
  }

  List<AccountingPeriodTable> _generatePeriods() {
    final periods = <AccountingPeriodTable>[];
    final createdAt = DateTime.now();

    if (frequency == PeriodFrequency.customDateSpan) {
      return [
        AccountingPeriodTable(
          id: 0,
          title: 'Custom Period',
          periodCode: 'FY2025',
          startDate: customStart,
          endDate: customEnd,
          createdAt: createdAt,
          status: autoOpenFirst
            ? AccountingPeriodStatus.open
            : AccountingPeriodStatus.planned,
          isOpeningPeriod: false,
        ),
      ];
    }

    final count = switch (frequency) {
      PeriodFrequency.monthly => 12,
      PeriodFrequency.quarterly => 4,
      PeriodFrequency.halfYear => 2,
      PeriodFrequency.retail445 => 12,
      PeriodFrequency.customDateSpan => 1,
    };

    for (int i = 0; i < count; i++) {
      late DateTime start;
      late DateTime end;

      switch (frequency) {
        case PeriodFrequency.monthly:
          start = DateTime(
            fiscalStart.year,
            fiscalStart.month + i,
          );
          end = DateTime(start.year, start.month + 1, 0);
          break;

        case PeriodFrequency.quarterly:
          start = DateTime(
            fiscalStart.year,
            fiscalStart.month + (i * 3),
          );
          end = DateTime(start.year, start.month + 3, 0);
          break;

        case PeriodFrequency.halfYear:
          start = DateTime(
            fiscalStart.year,
            fiscalStart.month + (i * 6),
          );
          end = DateTime(start.year, start.month + 6, 0);
          break;

        case PeriodFrequency.retail445:
          const weeks = [4, 4, 5];

          start = i == 0
              ? fiscalStart
              : periods.last.endDate.add(
                  const Duration(days: 1),
                );

          end = start.add(
            Duration(days: weeks[i % 3] * 7 - 1),
          );
          break;

        case PeriodFrequency.customDateSpan:
          start = customStart;
          end = customEnd;
          break;
      }

      periods.add(
        AccountingPeriodTable(
          id: 0,
          title: 'Period ${i + 1}',
          periodCode: 'FY2025',
          startDate: start,
          endDate: end,
          createdAt: createdAt,
          status: autoOpenFirst && i == 0
        ? AccountingPeriodStatus.open
        : AccountingPeriodStatus.planned,
          isOpeningPeriod: false,
        ),
      );
    }

    return periods;
  }

  @override
  Widget build(BuildContext context) {
    final periods = _generatePeriods();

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
                startDate: fiscalStart,
                onDateChanged: (date) =>
                    setState(() => fiscalStart = date),
              ),
              const SizedBox(height: 4),
              PeriodFrequencySelector(
                selected: frequency,
                onChanged: (value) =>
                    setState(() => frequency = value),
              ),
              if (frequency == PeriodFrequency.customDateSpan) ...[
                const SizedBox(height: 4),
                CustomDateRange(
                  startDate: customStart,
                  endDate: customEnd,
                  onStartChanged: (date) =>
                      setState(() => customStart = date),
                  onEndChanged: (date) =>
                      setState(() => customEnd = date),
                ),
              ],
              const SizedBox(height: 12),
              PeriodNamingSettings(
                controller: prefixController,
                autoOpen: autoOpenFirst,
                onAutoOpenChanged: (value) =>
                    setState(() => autoOpenFirst = value),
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
                      child: PeriodPreviewPanel(periods: periods),
                    ),
                  ],
                )
              : Column(
                  children: [
                    form,
                    const SizedBox(height: 12),
                    PeriodPreviewPanel(periods: periods),
                  ],
                ),
        );
      },
    );
  }
}
