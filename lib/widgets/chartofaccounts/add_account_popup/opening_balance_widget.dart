import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/rich_text_widget.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/specifications_textfield.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/suffix_text_container.dart';

class OpeningBalanceWidget extends StatelessWidget {
  const OpeningBalanceWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    const onSurfaceColor = Color.fromARGB(255, 248, 249, 255);

    return Column(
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
    );
  }
}
