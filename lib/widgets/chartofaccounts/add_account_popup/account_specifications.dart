import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/account_selector_header.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/specifications_textfield.dart';
import 'package:supa_ledger/widgets/text_field_widget.dart';

class AccountSpecifications extends StatelessWidget {
  const AccountSpecifications({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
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
                  crossAxisAlignment:  CrossAxisAlignment.start,
                  children: [
                    SpecificationsTextfield(
                      isRequired: true,
                      hintText: "1050",
                      labelText: "Account Code",
                      fieldHeight: 30,
                      suffix: Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: colors.surface,
                            border: Border.all(
                                color: Colors.grey.shade300,
                              ), // Subtle button border
                              borderRadius: BorderRadius.circular(2),
                          ),
                              padding: EdgeInsets.symmetric(horizontal: 4.0),
                          margin: EdgeInsets.symmetric(vertical: 4.0),
                          child: Text(
                            'Auto',
                            style: TextStyle(
                              fontSize: 11.0,
                              fontWeight: FontWeight.normal,
                              color: colors.secondary,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    RichText(
                      text: TextSpan(
                        style: TextStyle(color: colors.secondary, fontSize: 11.0),
                        children: [
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Icon(
                              Icons.bolt,
                              color: colors.secondary,
                              size: 11.0,
                            ),
                          ),
                          TextSpan(text: " Suggested next available: "),
                          TextSpan(
                            text: "1050",
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Flexible(
                flex: 3,
                child: Column(
                  crossAxisAlignment:  CrossAxisAlignment.start,
                  children: [
                    SpecificationsTextfield(
                      isRequired: true,
                      hintText: "Petty Cash Office Safe",
                      labelText: "Account Name/ Title",
                      fieldHeight: 30,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Recommended: Clear location or functional identifier for reconciliation.",
                      style: TextStyle(fontSize: 10),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
