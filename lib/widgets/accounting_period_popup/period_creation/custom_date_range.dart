
import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/accounting_period_popup/period_creation/fiscal_year_details.dart';

class CustomDateRange extends StatelessWidget {
  final DateTime startDate;
  final DateTime endDate;
  final ValueChanged<DateTime> onStartChanged;
  final ValueChanged<DateTime> onEndChanged;

  const CustomDateRange({
    super.key,
    required this.startDate,
    required this.endDate,
    required this.onStartChanged,
    required this.onEndChanged,
  });

  @override
  Widget build(BuildContext context) {
    return PeriodFormPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PeriodFormLabel('CUSTOM DATE RANGE'),
          Row(
            children: [
              Expanded(
                child: PeriodDateField(
                  date: startDate,
                  onChanged: onStartChanged,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: PeriodDateField(
                  date: endDate,
                  onChanged: onEndChanged,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
