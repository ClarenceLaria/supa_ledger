import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/appbar/avatar_widget.dart';
import 'package:supa_ledger/widgets/appbar/entry_options_buttons.dart';
import 'package:supa_ledger/widgets/chartofaccounts/popup/accounting_period_popup.dart';
import 'package:supa_ledger/widgets/text_field_widget.dart';

class CustomAppbar extends StatelessWidget {
  const CustomAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        final showSecondaryActions = width >= 1130;
        final showButtonLabels = width >= 1000;
        return Container(
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(width: 1, color: Colors.grey)),
            color: Colors.white,
          ),
          padding: EdgeInsets.all(20),
          height: 70,
          width: MediaQuery.sizeOf(context).width * 0.8,
          child: Row(
            spacing: 10,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Supa Ledger", style: textTheme.titleLarge),
              VerticalDivider(color: Colors.grey, thickness: 1, width: 1),
              SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.17,
                child: TextFieldWidget(
                  hintText: "Search code, name or balance",
                  icon: Icon(Icons.search_outlined, size: 16),
                  expandToParentHeight: true,
                  fieldHeight: 30,
                ),
              ),
              GestureDetector(
                onTap: (){
                  showDialog(
                    context: context,
                    barrierDismissible: true,
                    builder: (dialogContext) {
                      return AccountingPeriodPopup();
                    },
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: Theme.of(context).colorScheme.tertiary,
                        width: 2,
                      ),
                    ),
                  ),
                  child: Text(
                    "FY2026/M11",
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: textTheme.bodyMedium?.fontSize,
                    ),
                  ),
                ),
              ),
              Text(
                "KES/ USD",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: textTheme.bodySmall?.fontSize,
                  fontWeight: FontWeight.w600,
                ),
              ),
              EntryOptionsButtons(showButtonLabels: showButtonLabels),
              if (showSecondaryActions) ...[
                VerticalDivider(color: Colors.grey, thickness: 1, width: 1),
                IconButton(
                  tooltip: "Export PDF",
                  onPressed: () {},
                  icon: Icon(Icons.picture_as_pdf_outlined),
                ),
                IconButton(
                  tooltip: "Notifications",
                  onPressed: () {},
                  icon: Icon(Icons.notifications_none),
                ),
              ],
              VerticalDivider(color: Colors.grey, thickness: 1, width: 1),
              AvatarWidget(),
            ],
          ),
        );
      },
    );
  }
}
