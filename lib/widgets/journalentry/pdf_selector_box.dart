import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

class PdfSelectorBox extends StatelessWidget {
  const PdfSelectorBox({super.key});

  @override
  Widget build(BuildContext context) {
    final isSelected = true;
    final theme = Theme.of(context);

    return DottedBorder(
      options: RoundedRectDottedBorderOptions(
        radius: Radius.circular(10),
        color: Colors.grey,
        dashPattern: [10, 5],
      ),
      child: Container(
        height: 230,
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
                  children: [
                    Text(
                      "Drag & Drop Safaricom M-Pesa Statement (.pdf)",
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      "Supports Business Paybill, Till & Organization Statements",
                      style: theme.textTheme.bodySmall,
                    ),
                    Row(
                      children: [
                        OutlinedButton(
                          onPressed: () {},
                          child: Text("Browse Device"),
                        ),
                        Text("Max 25MB", style: TextStyle(fontSize: 13)),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            if (isSelected)
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Row(
                  spacing: 20,
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      size: 16,
                      color: theme.colorScheme.secondary,
                    ),
                    Text(
                      "PDF_Name",
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text("1.4 MB", style: TextStyle(fontSize: 13)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
