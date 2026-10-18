import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/buttons.dart';
import 'package:supa_ledger/widgets/chartofaccounts/popup/manual_entry_popup.dart';

class EntryOptionsButtons extends StatefulWidget {
  final bool showButtonLabels;

  const EntryOptionsButtons({super.key, required this.showButtonLabels});

  @override
  State<EntryOptionsButtons> createState() => _EntryOptionsButtonsState();
}

class _EntryOptionsButtonsState extends State<EntryOptionsButtons> {
  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 20,
      children: [
        if (widget.showButtonLabels)
          CustomOutlinedButton(
            btnText: "Sync Daraja",
            icon: Icons.sync_outlined,
          )
        else
          IconButton(
            tooltip: "Sync Daraja",
            onPressed: () {},
            icon: Icon(Icons.sync_outlined),
          ),

        if (widget.showButtonLabels)
          CustomElevatedButton(btnText: "New Manual Entry", icon: Icons.add,onPressed: (){
            showDialog<void>(
                context: context,
                barrierDismissible: true,
                builder: (dialogContext) {
                  return ManualEntryPopup();
                },
              );
          },)
        else
          IconButton(
            tooltip: "New Manual Entry",
            onPressed: () {
              showDialog<void>(
                context: context,
                barrierDismissible: true,
                builder: (dialogContext) {
                  return ManualEntryPopup();
                },
              );
            },
            icon: Icon(Icons.add),
          ),
      ],
    );
  }
}
