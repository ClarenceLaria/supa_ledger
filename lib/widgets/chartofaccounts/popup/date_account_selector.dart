import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/date_selector.dart';
import 'package:supa_ledger/widgets/text_field_widget.dart';

class DateAccountSelector extends StatefulWidget {
  const DateAccountSelector({super.key});

  @override
  State<DateAccountSelector> createState() => _DateAccountSelectorState();
}

class _DateAccountSelectorState extends State<DateAccountSelector> {
  DateTime _selectedDate = DateTime.now();
  String _selectedCategory = "Cash / Bank Adjustment";

  final List<String> _categories = [
    'Cash / Bank Adjustment',
    'Owner Equity / Drawings',
    'Asset Depreciation',
    'Supplier Adjustment',
  ];

  void onDateChanged(DateTime date) {
    setState(() {
      _selectedDate = date;
    });
  }

  void onCategorySelect(String cat) {
    setState(() {
      _selectedCategory = cat;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Colors.grey, width: 1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth >= 750;

                final dateAndReference = Row(
                  children: [
                    Expanded(
                      child: DateSelector(
                        label: 'Posting date',
                        selectedDate: _selectedDate,
                        onDateChanged: onDateChanged,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextFieldWidget(
                        hintText: 'INV-2026-###',
                        labelText: '* Source Doc/ Reference No.',
                        icon: const Icon(Icons.tag_outlined),
                      ),
                    ),
                  ],
                );

                final categorySelector = Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Transaction Category / Ledger Segment',
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _categories.map((item) {
                        final isSelected = _selectedCategory == item;

                        return ChoiceChip(
                          label: Text(item),
                          selected: isSelected,
                          onSelected: (_) => onCategorySelect(item),
                        );
                      }).toList(),
                    ),
                  ],
                );

                if (isWide) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 3, child: dateAndReference),
                      const SizedBox(width: 20),
                      Expanded(flex: 2, child: categorySelector),
                    ],
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    dateAndReference,
                    const SizedBox(height: 16),
                    categorySelector,
                  ],
                );
              },
            ),
            const SizedBox(height: 16),
            Text(
              'General Ledger Narration & Business Purpose',
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Purchase of office stationery & printer toner '
                      'via petty cash / NCBA settlement',
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Edit narration',
                    onPressed: () {},
                    icon: const Icon(Icons.edit_note_outlined),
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
