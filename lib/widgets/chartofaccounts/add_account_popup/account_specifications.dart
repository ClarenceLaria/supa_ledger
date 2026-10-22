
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
    const onSurfaceColor = Color.fromARGB(255, 248, 249, 255);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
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
        const Divider(thickness: 0.25, color: Colors.grey),
        const SizedBox(height: 6),

        // Account Code and Account Name
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 1,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SpecificationsTextfield(
                    isRequired: true,
                    hintText: "1050",
                    labelText: "Account Code",
                    fieldHeight: 40,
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
            const SizedBox(width: 12),
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SpecificationsTextfield(
                    isRequired: true,
                    hintText: "Petty Cash Office Safe",
                    labelText: "Account Name/ Title",
                    fieldHeight: 40,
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

        const SizedBox(height: 16),

        // Description
        SpecificationsTextfield(
          hintText: "Fund to run daily operations",
          labelText: "Description/ Purpose",
          fieldHeight: 30,
        ),
        const SizedBox(height: 16),

        // Normal Balance and Opening Balance
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 1,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SpecificationsTextfield(
                    isRequired: true,
                    hintText: "Debit",
                    labelText: "Normal Balance",
                    fieldHeight: 30,
                    color: colors.surface,
                    icon: const Icon(Icons.lock_outline, size: 14,),
                    prefix: Padding(
                      padding: const EdgeInsets.only(left: 8.0,),
                      child: Text(
                        "⬤",
                        style: TextStyle(
                          fontSize: 16,
                          color: colors.secondary,
                        ),
                      ),
                    ),
                    suffix: SuffixTextContainer(
                      bgColor: onSurfaceColor,
                      textColor: colors.secondary,
                      text: "LOCKED",
                    ),
                  ),
                  const SizedBox(height: 4),
                  RichTextWidget(
                    text: "Increases via Debit vouchers",
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SpecificationsTextfield(
                    isRequired: true,
                    hintText: "0.00",
                    labelText: "Opening Balance & Type",
                    fieldHeight: 30,
                    prefix: SuffixTextContainer(
                      bgColor: colors.surface,
                      textColor: Colors.black,
                      text: "KES",
                      hasMargin: false,
                      vertpadding: 6,
                    ),
                    suffix: SuffixTextContainer(
                      bgColor: onSurfaceColor,
                      textColor: colors.secondary,
                      text: "LOCKED",
                    ),
                  ),
                  const SizedBox(height: 4),
                  RichTextWidget(
                    text: " Offsets automatically against",
                    boldText: " 3900 · Opening Balance Equity",
                    icon: Icons.info_outline,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
