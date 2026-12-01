import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/accounting_period_popup/accounting_period_popup_header.dart';
import 'package:supa_ledger/widgets/accounting_period_popup/accounting_period_summary.dart';

class AccountingPeriodPopup extends StatelessWidget {
  const AccountingPeriodPopup({super.key});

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
              AccountingPeriodSummary(),
            ],
          ),
        ),
      ),
    );
  }
}