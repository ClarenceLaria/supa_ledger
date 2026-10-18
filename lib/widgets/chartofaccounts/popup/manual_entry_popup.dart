import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/chartofaccounts/popup/account_allocations.dart';
import 'package:supa_ledger/widgets/chartofaccounts/popup/date_account_selector.dart';
import 'package:supa_ledger/widgets/chartofaccounts/popup/double_entry_validation.dart';
import 'package:supa_ledger/widgets/chartofaccounts/popup/popup_header.dart';

class ManualEntryPopup extends StatelessWidget {
  const ManualEntryPopup({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        children: [
          PopupHeader(),
          DateAccountSelector(),
          AccountAllocations(),
          DoubleEntryValidation(),
        ],
      ),
    );
  }
}
