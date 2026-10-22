import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/suffix_text_container.dart';

class PreviewHeader extends StatelessWidget {
  const PreviewHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(children: [
      Icon(Icons.visibility_outlined, size: 20, color: colors.secondary),
      const SizedBox(width: 10,),
      Expanded(child: Text(
        "Live Ledger Preview",
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w700,
        ),
      )),
      SuffixTextContainer(bgColor: colors.secondary, textColor: Colors.white, text: "READY")
    ],);
  }
}