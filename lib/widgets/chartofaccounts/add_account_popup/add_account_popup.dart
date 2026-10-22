import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/account_form.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/live_ledger_preview.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/progress_indicator.dart';
import 'package:supa_ledger/widgets/chartofaccounts/popup/popup_footer.dart';
import 'package:supa_ledger/widgets/chartofaccounts/popup/popup_header.dart';

class AddAccountPopup extends StatelessWidget {
  const AddAccountPopup({super.key});

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);

    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
        side: const BorderSide(color: Colors.grey),
      ),
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        width: screen.width < 1000 ? screen.width * 0.92 : 1300,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: screen.height * 0.9),
          child: Column(
            children: [
              const PopupHeader(
                title: "Create Ledger Account",
                badgeText: "COA-GEN-KE",
                description:
                    "Configure general ledger properties with automated IFRS normal balance enforcement.",
              ),
              const SizedBox(height: 10),
              ProgressIndicatorWidget(),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Flexible(flex: 3, child: AccountForm()),
                      SizedBox(width: 10,),
                      Flexible(
                        flex: 1,
                        child: LiveLedgerPreview(
                          accountCode: '1050',
                          accountName: 'Petty Cash Office Safe',
                          accountType: 'Assets',
                          accountSubType: '1000 Current Assets',
                          initialBalance: 75000,
                          currency: 'KES',
                          exchangeRate: 129,
                          postingCode: '1050 (Leaf Account)',
                          financialStatement: 'Balance Sheet (SOFP)',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              PopupFooter(),
            ],
          ),
        ),
      ),
    );
  }
}
