import 'package:dotted_border/dotted_border.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

class PdfSelectorBox extends StatefulWidget {
  const PdfSelectorBox({super.key});

  @override
  State<PdfSelectorBox> createState() => _PdfSelectorBoxState();
}

class _PdfSelectorBoxState extends State<PdfSelectorBox> {
  String? _selectedFileName;
  String? _selectedFilePath; 
  String? _selectedFileSize;

  Future<void> _pickPdfFile() async {
    try {
      final PlatformFile? file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );

      if (file != null) {
        int bytes = file.lengthSync() ?? await file.length() ?? 0;
        double sizeInMb = bytes / (1024*1024);

        setState(() {
          _selectedFileSize = sizeInMb.toStringAsFixed(2);
          _selectedFileName = file.name;
          _selectedFilePath = file.path;
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error picking file: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DottedBorder(
      options: RoundedRectDottedBorderOptions(
        radius: Radius.circular(10),
        color: Colors.grey,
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
                          onPressed: _pickPdfFile,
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
            if (_selectedFilePath != null)...[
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
                        _selectedFileName!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(_selectedFileSize!, style: TextStyle(fontSize: 13)),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
