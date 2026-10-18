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
      shape: Border.all(color: Colors.grey, width: 2),
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(
                child: Row(
                  children: [
                    Expanded(
                      child: DateSelector(
                        label: "Posting date",
                        selectedDate: _selectedDate,
                        onDateChanged: onDateChanged,
                      ),
                    ),
                    Expanded(
                      child: TextFieldWidget(
                        hintText: "INV-2026-###",
                        labelText: "* Source Doc/ Refrence No.",
                        icon: Icon(Icons.tag_outlined),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                child: Column(
                  children: [
                    Text(
                      "Transaction Category/ Ledger Segment",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    ListView.builder(
                      itemCount: _categories.length,
                      controller: ScrollController(),
                      physics: AlwaysScrollableScrollPhysics(),
                      scrollDirection: Axis.horizontal,

                      itemBuilder: (context, index) {
                        final item = _categories[index];
                        return GestureDetector(
                          onTap: () {onCategorySelect(item);},
                          child: Container(
                            color: _selectedCategory == item ? theme.colorScheme.secondary : Colors.white,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(2),
                            ),
                            child: Text(
                              _selectedCategory,
                              style: TextTheme.of(context).bodySmall,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
          
          Text("General Ledger Narration & Business Purpose", style:TextStyle(fontSize:  theme.textTheme.bodySmall?.fontSize, fontWeight: FontWeight.w600)),
          Container(
            color: Colors.white,
            padding: EdgeInsets.all(10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Purchase of office stationery & printer toner via petty cash / NCBA settlement", style: TextStyle(fontSize: 16),),
                Icon(Icons.edit_note_outlined)
              ],
            ))
        ],
      ),
    );
  }
}
