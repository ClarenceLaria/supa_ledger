import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/accounting_period_popup/accounting_period_popup_footer.dart';
import 'package:supa_ledger/widgets/accounting_period_popup/accounting_period_popup_header.dart';
import 'package:supa_ledger/widgets/accounting_period_popup/accounting_period_summary.dart';
import 'package:supa_ledger/widgets/accounting_period_popup/accounting_period_tabs.dart';
import 'package:supa_ledger/widgets/accounting_period_popup/closing_integrity_notice.dart';
import 'package:supa_ledger/widgets/accounting_period_popup/new_period_tab.dart';

class AccountingPeriodPopup extends StatefulWidget {
  const AccountingPeriodPopup({super.key});

  @override
  State<AccountingPeriodPopup> createState() => _AccountingPeriodPopupState();
}

class _AccountingPeriodPopupState extends State<AccountingPeriodPopup> {
  int selectedIndex = 0;

  final List<AccountingTabItem> items = [
    AccountingTabItem(icon: Icons.calendar_view_month_outlined, title: "All Periods (FY2026)"),
    AccountingTabItem(icon: Icons.add_circle_outline, title: "New Fiscal Period / Month"),
    AccountingTabItem(icon: Icons.tune, title: "Fiscal Rules & Grace Days"),
    AccountingTabItem(icon: Icons.fact_check_outlined, title: "Closing Checklist"),
  ];

  final List<Widget> tabs = [
    Center(child: Text("Tab 1")),
    const NewPeriodTab(),
    Center(child: Text("Tab 3")),
    Center(child: Text("Tab 4")),
  ];

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.symmetric(vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(2),
        side: const BorderSide(color: Colors.grey),
      ),
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        width: screen.width < 1000 ? screen.width * 0.92 : 1200,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: screen.height * 0.9),
          child: Column(
            children: [
              AccountingPeriodPopupHeader(),
              const SizedBox(height: 5,),
              AccountingPeriodSummary(),
              const SizedBox(height: 5,),
              AccountingPeriodTabs(selectedIndex: selectedIndex, items: items, onTap: (value) {setState(() {
                selectedIndex = value;
              });},),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                        child: tabs[selectedIndex],
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: const ClosingIntegrityNotice(),
                      ),
                      const SizedBox(height: 20,)
                    ],
                  ),
                ),
              ),
              const AccountingPeriodPopupFooter(),
            ],
          ),
        ),
      ),
    );
  }
}