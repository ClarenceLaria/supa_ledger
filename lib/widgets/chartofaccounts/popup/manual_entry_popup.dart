
import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/chartofaccounts/popup/account_allocations.dart';
import 'package:supa_ledger/widgets/chartofaccounts/popup/date_account_selector.dart';
import 'package:supa_ledger/widgets/chartofaccounts/popup/double_entry_validation.dart';
import 'package:supa_ledger/widgets/chartofaccounts/popup/popup_footer.dart';
import 'package:supa_ledger/widgets/chartofaccounts/popup/popup_header.dart';

class ManualEntryPopup extends StatelessWidget {
  const ManualEntryPopup({super.key});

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
        borderRadius: BorderRadius.circular(12),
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
              const PopupHeader(title:"Create Manual Journal Voucher",badgeText: "⬤ FY2026/ M11 (Open)", description: "Enter balanced double-entry accounting transactions. Debits must equal Credits before posting.",),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      DateAccountSelector(),
                      SizedBox(height: 16),
                      AccountAllocations(),
                      SizedBox(height: 16),
                      DoubleEntryValidation(),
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
