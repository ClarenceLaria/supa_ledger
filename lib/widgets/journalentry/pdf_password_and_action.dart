import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/buttons.dart';
import 'package:supa_ledger/widgets/journalentry/pdf_password_field.dart';
import 'package:supa_ledger/widgets/journalentry/table_checkbox.dart';

class PdfPasswordAndAction extends StatelessWidget {
  const PdfPasswordAndAction({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        PdfPasswordField(),

        const SizedBox(height: 16),

        Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  TableCheckbox(isChecked: true),

                  const SizedBox(width: 6),

                  Expanded(
                    child: Text(
                      'Auto-map narration to Chart of Accounts '
                      '(Rule ML-KE-24)',
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontSize: 11,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 12),

            CustomFilledButton(
              btnText: 'Decrypt & Parse Transactions',
              icon: Icons.storage_outlined,
            ),
          ],
        ),
      ],
    );
  }
}