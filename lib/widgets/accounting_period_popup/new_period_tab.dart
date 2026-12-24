import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/accounting_period_popup/period_creation/bulk_period_tab.dart';
import 'package:supa_ledger/widgets/accounting_period_popup/period_creation/single_period_tab.dart';

class NewPeriodTab extends StatelessWidget {
  const NewPeriodTab({super.key});


  @override
  Widget build(BuildContext context) {
    final selectedDate = DateTime.now();
    final colorScheme = Theme.of(context).colorScheme;
    
    return Container(
      width: double.infinity,
      height: 480,
      // decoration: BoxDecoration(
      //   color: Theme.of(context).colorScheme.surface,
      //   borderRadius: BorderRadius.circular(2),
      // ),
      padding: const EdgeInsets.symmetric(vertical: 10,),
      child: DefaultTabController(
        length: 2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(2),
              ),
              child: TabBar(
                indicatorSize: TabBarIndicatorSize.tab,
                indicator: BoxDecoration(
                  color: colorScheme.surface,
                ),
                dividerColor: Colors.transparent,
                tabs: const [
                  Tab(
                    height: 50,
                    child: Row(
                      children: [
                        Icon(Icons.calendar_view_month_outlined),
                        SizedBox(width: 10,),
                        Text('Bulk Periods',)
                      ],
                    ),
                  ),
                  Tab(
                    height: 50,
                    child: Row(
                      children: [
                        Icon(Icons.calendar_today_outlined),
                        SizedBox(width: 10,),
                        Text('Single Period',)
                      ],
                    ),
                  ),
                ],
              ),
            ),
      
            const SizedBox(height: 16),
      
            Expanded(
              child: TabBarView(
                children: [
                  BulkFiscalPeriodTab(
                    onGenerate: (periods) {
                      // onCreate?.call(periods);
                    },
                  ),
      
                  SingleCustomPeriodTab(
                    onCreate: (period) {
                      // onCreate?.call([period]);
                    },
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