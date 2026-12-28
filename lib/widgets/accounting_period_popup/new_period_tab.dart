import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/accounting_period_popup/period_creation/bulk_period_tab.dart';
import 'package:supa_ledger/widgets/accounting_period_popup/period_creation/single_period_tab.dart';

class NewPeriodTab extends StatelessWidget {
  const NewPeriodTab({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return DefaultTabController(
      length: 2,
      child: Column(
        mainAxisSize: MainAxisSize.min,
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
                      SizedBox(width: 10),
                      Text('Bulk Periods'),
                    ],
                  ),
                ),
                Tab(
                  height: 50,
                  child: Row(
                    children: [
                      Icon(Icons.calendar_today_outlined),
                      SizedBox(width: 10),
                      Text('Single Period'),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          Builder(
            builder: (context) {
              final tabController = DefaultTabController.of(context);

              return AnimatedBuilder(
                animation: tabController,
                builder: (context, child) {
                  return tabController.index == 0
                      ? BulkFiscalPeriodTab(
                          onGenerate: (periods) {},
                        )
                      : SingleCustomPeriodTab(
                          onCreate: (period) {},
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