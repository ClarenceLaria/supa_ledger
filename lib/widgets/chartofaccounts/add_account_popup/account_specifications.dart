import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/account_selector_header.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/rich_text_widget.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/specifications_textfield.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/suffix_text_container.dart';

class AccountSpecifications extends StatelessWidget {
  const AccountSpecifications({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final onSurfaceColor = Color.fromARGB(255, 248, 249, 255);
    return Column(
      children: [
        AccountSelectorHeader(
          title: "Account Specification & Ledger Rules",
          widget: Text(
            "Step 3 of 3",
            style: TextStyle(
              color: colors.secondary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Divider(thickness: 0.25, color: Colors.grey),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Flexible(
                flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SpecificationsTextfield(
                      isRequired: true,
                      hintText: "1050",
                      labelText: "Account Code",
                      fieldHeight: 30,
                      suffix: SuffixTextContainer(
                        bgColor: colors.surface,
                        textColor: colors.secondary,
                        text: "Auto",
                      ),
                    ),
                    const SizedBox(height: 4),
                    RichTextWidget(
                      boldText: "1050",
                      text: " Suggested next available: ",
                      icon: Icons.bolt,
                      color: colors.secondary,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Flexible(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SpecificationsTextfield(
                      isRequired: true,
                      hintText: "Petty Cash Office Safe",
                      labelText: "Account Name/ Title",
                      fieldHeight: 30,
                    ),
                    const SizedBox(height: 4),
                    RichTextWidget(
                      text:
                          "Recommended: Clear location or functional identifier for reconciliation.",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SpecificationsTextfield(
          hintText: "Fund to run daily operations",
          labelText: "Description/ Purpose",
          fieldHeight: 100,
        ),
        IntrinsicHeight(
          child: Row(
            children: [
              Column(
                children: [
                  Flexible(
                    flex:1,
                    child: SpecificationsTextfield(
                      isRequired: true,
                      hintText: "Debit",
                      labelText: "Normal Balance",
                      fieldHeight: 30,
                      color: colors.surface,
                      icon: Icon(Icons.lock_outline),
                      prefix: Text(
                        "⬤",
                        style: TextStyle(fontSize: 16, color: colors.secondary),
                      ),
                      suffix: SuffixTextContainer(
                        bgColor: onSurfaceColor,
                        textColor: colors.secondary,
                        text: "LOCKED",
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  RichTextWidget(text: "Increases via Debit vouchers"),
                ],
              ),
              const SizedBox(width: 10),
              Column(
                children: [
                  Flexible(
                    flex:1,
                    child: SpecificationsTextfield(
                      isRequired: true,
                      hintText: "0.00",
                      labelText: "Opening Balance & Type",
                      fieldHeight: 30,
                      prefix: Text(
                        "⬤",
                        style: TextStyle(fontSize: 16, color: colors.secondary),
                      ),
                      suffix: SuffixTextContainer(
                        bgColor: onSurfaceColor,
                        textColor: colors.secondary,
                        text: "LOCKED",
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  RichTextWidget(text: "Increases via Debit vouchers"),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
