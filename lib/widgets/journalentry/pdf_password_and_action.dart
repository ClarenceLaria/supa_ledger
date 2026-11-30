import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supa_ledger/features/mpesa_statement/presentation/view_models/mpesa_import_view_model.dart';
import 'package:supa_ledger/widgets/buttons.dart';
import 'package:supa_ledger/widgets/journalentry/pdf_password_field.dart';
import 'package:supa_ledger/widgets/journalentry/table_checkbox.dart';
import 'package:supa_ledger/widgets/toast.dart';

class PdfPasswordAndAction extends StatelessWidget {
  const PdfPasswordAndAction({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Consumer<MpesaImportViewModel>(
      builder: (context, provider, child) {
        return Column(
          children: [
            PdfPasswordField(),

            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      TableCheckbox(value: true,onChanged: (val){},),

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
                  onPressed: () async {
                    final statementType = provider.statementType?.trim().toLowerCase();
                    if(provider.globalExtractionAccount == null){
                      toast(context, isError: true, text: 'Kindly select the Global $statementType Account',);
                    }
                    // 1. Validate statement type.
                    if (statementType == null || statementType.isEmpty) {
                      toast( context, isError: true, text: 'Kindly select a statement type',                      );
                      return;
                    }

                    // 2. Validate PDF selection.
                    if (provider.selectedFilePath == null || provider.selectedFilePath!.isEmpty) {
                      toast(context,isError: true,text: 'Kindly select a PDF statement',);
                      return;
                    }

                    // 3. Route to the appropriate import method.
                    switch (statementType) {
                      case 'till':
                        await provider.importTillStatement();
                        break;

                      case 'phone':
                        if (provider.password == null || provider.password!.trim().isEmpty) {
                          toast(context,isError: true,text: 'Password is required',);
                          return;
                        }
                        await provider.importStatement();
                        break;

                      case 'pochi':toast(context,isError: true,text: 'Pochi la Biashara import is not yet supported',);
                        return;

                      case 'paybill':toast(context,isError: true,text: 'Paybill import is not yet supported',);
                        return;

                      default:
                        debugPrint(
                          'Unsupported statement type received: "$statementType"',
                        );
                        toast(context,isError: true,text: 'Unsupported statement type: $statementType',);
                        return;
                    }

                    if (!context.mounted) return;

                    // 4. Check whether the ViewModel encountered an error.
                    if (provider.errorMessage != null &&
                        provider.errorMessage!.isNotEmpty) {
                      toast(
                        context,
                        isError: true,
                        text: provider.errorMessage!,
                      );
                      return; // Important: do not show success after failure.
                    }

                    // 5. Show success only when the import completed without an error.
                    toast(context, text: 'Transactions extracted successfully');
                  },
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
