import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supa_ledger/features/mpesa_statement/presentation/view_models/mpesa_import_view_model.dart';

class PdfSelectorBox extends StatelessWidget {
  const PdfSelectorBox({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Consumer<MpesaImportViewModel>(
      builder: (context, provider, child) {
        return DottedBorder(
          options: RoundedRectDottedBorderOptions(
            radius: Radius.circular(10),
            color: provider.selectedFilePath != null ? Colors.green : Colors.grey,
            dashPattern: [10, 5],
          ),
          child: Container(
            padding: EdgeInsets.all(10),
            color: theme.colorScheme.surface,
            child: Column(
              children: [
                Row(
                  children: [
                    SizedBox.square(
                      dimension: 60,
                      child: ColoredBox(
                        color: Colors.white,
                        child: Center(
                          child: Icon(
                            Icons.picture_as_pdf_outlined,
                            size: 22,
                            color: theme.colorScheme.error,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Column(
                      spacing: 5,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Drag & Drop Safaricom M-Pesa\nStatement (.pdf)",
                          softWrap: true,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          "Supports Business Paybill, Till & Organization \nStatements",
                          style: theme.textTheme.bodySmall,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            OutlinedButton(
                              onPressed: provider.pickPdfFile,
                              child: Text("Browse Device"),
                            ),
                            const SizedBox(width: 30,),
                            Text("Max 25MB", style: TextStyle(fontSize: 13)),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                if (provider.selectedFilePath != null)...[
                  const SizedBox(height: 10,),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(2),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 5, vertical: 3),
                    width: 350,
                    child: Row(
                      spacing: 20,
                      children: [
                        Icon(
                          Icons.check_circle_outline,
                          size: 16,
                          color: theme.colorScheme.secondary,
                        ),
                        SizedBox(
                          width: 230,
                          child: Text(
                            provider.selectedFileName!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Text(provider.selectedFileSize!, style: TextStyle(fontSize: 13)),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      }
    );
  }
}
