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
                  onPressed: () async {
                    final statementType = provider.statementType?.trim().toLowerCase();
                    debugPrint('Selected statement type: "$statementType"');
                    // 1. Validate statement type.
                    if (provider.statementType == null || provider.statementType!.isEmpty) {
                      toast(
                        context,
                        isError: true,
                        text: 'Kindly select a statement type',
                      );
                      return;
                    }
                    // 2. Validate PDF selection.
                    if (provider.selectedFilePath == null || provider.selectedFilePath!.isEmpty) {
                      toast( context, isError: true, text: 'Kindly select a PDF statement',);
                      return;
                    }
                    
                    // 3. Route to the appropriate import method.
                    switch (provider.statementType) {
                      case 'till':
                        await provider.importTillStatement();
                        break;

                      case 'phone':
                        // Personal M-Pesa statements require a password.
                        if (provider.password == null || provider.password!.trim().isEmpty) {
                          toast( context, isError: true, text: 'Password is required',);
                          return;
                        }
                        await provider.importStatement();
                        break;

                      case 'pochi':
                        toast(context,isError: true,text: 'Pochi la Biashara import is not yet supported',);
                        break;

                      case 'paybill':
                        toast(context,isError: true,text: 'Paybill import is not yet supported',);
                        break;

                      default: toast(context,isError: true,text: 'Unsupported statement type',);
                    }
                    if (!context.mounted) return;

                    if (provider.errorMessage != null &&
                        provider.errorMessage!.isNotEmpty) {
                      toast(context,isError: true,text: provider.errorMessage!,);
                    }
                    toast(context, text:"Transactions extracted successfully");
                  },
                ),
              ],
            ),
          ],
        );
      }
    );
  }
}