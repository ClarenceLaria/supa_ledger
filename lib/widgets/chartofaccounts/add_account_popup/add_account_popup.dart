
import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/account_form.dart';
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
      insetPadding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 24,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
        side: const BorderSide(color: Colors.grey),
      ),
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        width: screen.width < 1000 ? screen.width * 0.92 : 1000,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: screen.height * 0.85,
          ),
          child: Column(
            children: [
              const PopupHeader(title:"Create Ledger Account",badgeText: "COA-GEN-KE", description: "Configure general ledger properties with automated IFRS normal balance enforcement.",),
              const SizedBox(height: 10,),
              ProgressIndicatorWidget(),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: const Row(
                    children: [
                      Flexible(flex: 3,child: AccountForm()),
                      Flexible(flex: 1,child: Center(child: Text("center"),)),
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
