
import 'package:flutter/material.dart';
import 'package:supa_ledger/features/accounting_period/domain/accounting_period.dart';
import 'package:supa_ledger/widgets/date_selector.dart';
import 'package:supa_ledger/widgets/text_field_widget.dart';

class FiscalYearDetails extends StatelessWidget {
  final TextEditingController controller;
  final DateTime startDate;
  final ValueChanged<DateTime> onDateChanged;

  const FiscalYearDetails({
    super.key,
    required this.controller,
    required this.startDate,
    required this.onDateChanged,
  });

  @override
  Widget build(BuildContext context) {
    return PeriodFormPanel(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: TextFieldWidget(hintText: "FY2025", labelText: "FISCAL YEAR LABEL", controller: controller,)),
          const SizedBox(width: 12),
          Expanded(child: DateSelector(label: "FISCAL YEAR START DATE", selectedDate: startDate, onDateChanged: (value) => onDateChanged(value))),
        ],
      ),
    );
  }
}

class PeriodFormPanel extends StatelessWidget {
  final Widget child;

  const PeriodFormPanel({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 16, left: 16, right:16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(6),
      ),
      child: child,
    );
  }
}

class PeriodFormLabel extends StatelessWidget {
  final String text;

  const PeriodFormLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class PeriodDateField extends StatelessWidget {
  final DateTime date;
  final ValueChanged<DateTime> onChanged;

  const PeriodDateField({
    super.key,
    required this.date,
    required this.onChanged,
  });

  Future<void> _selectDate(BuildContext context) async {
    final selected = await showDatePicker(
      context: context,
      initialDate: date,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );

    if (selected != null) onChanged(selected);
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _selectDate(context),
      child: InputDecorator(
        decoration: const InputDecoration(
          filled: true,
          isDense: true,
          suffixIcon: Icon(Icons.calendar_today, size: 16),
          border: OutlineInputBorder(
            borderSide: BorderSide.none,
          ),
          fillColor: Colors.white,
        ),
        child: Text(
          '${date.day.toString().padLeft(2, '0')}/'
          '${date.month.toString().padLeft(2, '0')}/'
          '${date.year}',
        ),
      ),
    );
  }
}

class PeriodFrequencySelector extends StatelessWidget {
  final PeriodFrequency selected;
  final ValueChanged<PeriodFrequency> onChanged;

  const PeriodFrequencySelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    const options = [
      (
        PeriodFrequency.monthly,
        'Monthly (12 Periods)',
        'Standard calendar months (Jan–Dec)',
      ),
      (
        PeriodFrequency.quarterly,
        'Quarterly (4 Periods)',
        'Q1–Q4 reporting blocks',
      ),
      (
        PeriodFrequency.halfYear,
        'Half-Year (2 Periods)',
        'H1 & H2 bi-annual',
      ),
      (
        PeriodFrequency.retail445,
        '4-4-5 Retail Calendar',
        '52/53-week retail blocks',
      ),
      (
        PeriodFrequency.customDateSpan,
        'Custom Date Span',
        'Manual start & end dates',
      ),
    ];

    return PeriodFormPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PeriodFormLabel(
            'PERIOD FREQUENCY & CALENDAR STRUCTURE',
          ),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns =
                  constraints.maxWidth >= 420 ? 2 : 1;

              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: options.length,
                gridDelegate:
                    SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 7,
                  childAspectRatio: columns == 2 ? 2.5 : 3.5,
                  mainAxisExtent: 60,
                ),
                itemBuilder: (context, index) {
                  final option = options[index];

                  return FrequencyOptionCard(
                    value: option.$1,
                    title: option.$2,
                    subtitle: option.$3,
                    selected: selected == option.$1,
                    onTap: () => onChanged(option.$1),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class FrequencyOptionCard extends StatelessWidget {
  final PeriodFrequency value;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  const FrequencyOptionCard({
    super.key,
    required this.value,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(5),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(5),
          border: Border.all(
            color: selected
                ? theme.colorScheme.secondary
                : theme.dividerColor.withValues(alpha: 0.15),
            width: selected ? 1.5 : 0.7,
          ),
        ),
        child: Row(
          children: [
            Icon(
              selected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              size: 17,
              color: selected
                  ? theme.colorScheme.secondary
                  : null,
            ),
            const SizedBox(width: 7),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.labelLarge,
                  ),
                  Text(
                    subtitle,
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
