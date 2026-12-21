import 'package:flutter/material.dart';
import 'package:supa_ledger/data/new_period_settings.dart';
import 'package:supa_ledger/widgets/accounting_period_popup/grace_window_field.dart';
import 'package:supa_ledger/widgets/boolean_dropdown.dart';
import 'package:supa_ledger/widgets/date_selector.dart';
import 'package:supa_ledger/widgets/journalentry/table_checkbox.dart';
import 'package:supa_ledger/widgets/text_field_widget.dart';

class NewPeriodTab extends StatefulWidget {
  const NewPeriodTab({super.key});

  @override
  State<NewPeriodTab> createState() => _NewPeriodTabState();
}

class _NewPeriodTabState extends State<NewPeriodTab> {
  final selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 480,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(2),
      ),
      padding: const EdgeInsets.symmetric(vertical: 20,),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              children: [
                Icon(Icons.calendar_month_outlined, size: 20, color: Colors.green,),
                const SizedBox(width: 5,),
                Text("Provision New Accounting Period/ Sub-Period", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),),
                const Spacer(),
                Text("East Africa Financial Period Format", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: Colors.grey),),
              ],
            ),
          ),
          const SizedBox(height: 10,),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                children: [
                  GridView.count(
                    mainAxisExtent: 80,
                    crossAxisCount: 3,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 0,
                    childAspectRatio: 1,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    children: [
                      TextFieldWidget(hintText: "December 2026 - Year End Closing", labelText: "PERIOD TITLE & DESCRIPTION",),
                      TextFieldWidget(hintText: "FY2026-M12", labelText: "STANDARD LEDGER PERIOD CODE",),
                      BooleanDropdown(labelText: "Is Opening Period",),
                      // TextFieldWidget(hintText: "FY2024 (01 JAN 2026 - 31 DEC 2026)", labelText: "ASSOCIATED FISCAL YEAR",),
                      DateSelector(label: "PERIOD START DATE", selectedDate: selectedDate, onDateChanged: (value){}),
                      DateSelector(label: "PERIOD END DATE", selectedDate: selectedDate, onDateChanged: (value){}),
                      // GraceWindowField(),
                    ],
                  ),
                
                Text("Posting Control Policies for this Period", style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700,),),
                const SizedBox(height: 10,),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: accountingPeriodSettings.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    mainAxisExtent: 100
                  ),
                  itemBuilder: (context, index) {
                    final setting = accountingPeriodSettings[index];
              
                    return Container(
                      height: 80,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(2),
                        color: Colors.white,
                      ),
                      padding: const EdgeInsets.all(10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TableCheckbox(
                            value: true,
                            onChanged: (val) {},
                          ),
                          const SizedBox(width: 5),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  setting.title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 12,
                                  ),
                                ),
                                Text(
                                  setting.description,
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}