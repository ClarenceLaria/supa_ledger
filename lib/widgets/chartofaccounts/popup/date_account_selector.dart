import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/date_selector.dart';

class DateAccountSelector extends StatefulWidget {
  const DateAccountSelector({super.key});

  @override
  State<DateAccountSelector> createState() => _DateAccountSelectorState();
}

class _DateAccountSelectorState extends State<DateAccountSelector> {
  DateTime _selectedDate = DateTime.now();

  void onDateChanged(DateTime date) {
    setState(() {
      _selectedDate = date;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: Border.all(color: Colors.grey, width: 2),
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(
                child: Row(
                  children: [
                    DateSelector(
                      label: "Posting date",
                      selectedDate: _selectedDate,
                      onDateChanged: onDateChanged,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
