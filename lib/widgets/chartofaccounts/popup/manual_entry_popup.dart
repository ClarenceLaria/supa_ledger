import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/chartofaccounts/popup/account_allocations.dart';
import 'package:supa_ledger/widgets/chartofaccounts/popup/date_account_selector.dart';
import 'package:supa_ledger/widgets/chartofaccounts/popup/double_entry_validation.dart';
import 'package:supa_ledger/widgets/chartofaccounts/popup/popup_header.dart';

class ManualEntryPopup extends StatelessWidget {
  const ManualEntryPopup({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 24,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(
          color: Colors.grey,
          width: 1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        width: 850,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.85,
          ),
          child: SizedBox(
            width: 900,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                PopupHeader(),
                Flexible(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        DateAccountSelector(),
                        AccountAllocations(),
                        DoubleEntryValidation(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
