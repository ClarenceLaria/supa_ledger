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
        borderRadius: BorderRadius.circular(2),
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
                        icon: const Icon(Icons.tag_outlined, size: 16),
                        fieldHeight: 36,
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
                    SizedBox(
                      width: 350,
                      height: 40,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.only(right: 10),
                        itemCount: _categories.length,
                        itemBuilder: (BuildContext context, int index) {
                          final item = _categories[index];
                          final isSelected = _selectedCategory == item;

                          return Padding(
                            padding: const EdgeInsets.only(right: 8, bottom: 2),
                            child: ChoiceChip(
                              label: Text(item),
                              labelStyle: theme.textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                              selected: isSelected,
                              showCheckmark: false,
                              backgroundColor: Colors.white,
                              selectedColor: theme.colorScheme.secondary,
                              onSelected: (_) => onCategorySelect(item),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(2), side: BorderSide(color: Colors.grey,width: 0.5)),
                              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                            ),
                          );
                        },
                      ),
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
              height: 40,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(2),
                border: Border.all(color: Colors.grey),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Expanded(
                    child: Text(
                      'Purchase of office stationery & printer toner '
                      'via petty cash / NCBA settlement',
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Edit narration',
                    onPressed: () {},
                    icon: const Icon(Icons.edit_note_outlined),
                    padding: EdgeInsets.zero,
                    constraints: BoxConstraints(maxHeight: 32, maxWidth: 32),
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
