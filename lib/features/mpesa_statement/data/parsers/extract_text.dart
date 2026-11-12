import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:supa_ledger/features/mpesa_statement/data/parsers/mpesa_parser.dart';
import 'package:supa_ledger/features/mpesa_statement/data/parsers/unlock_pdf.dart';
import 'package:supa_ledger/features/mpesa_statement/presentation/view_models/mpesa_import_view_model.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:file_picker/file_picker.dart';

Future<void> extractText(PdfDocument unlockedPdf) async {
  try {
    PdfTextExtractor extractor = PdfTextExtractor(unlockedPdf);

    final lines = extractor.extractTextLines();

    final parser = MpesaStatementParser();

    final transactions = parser.parse(lines);

    print('Total transactions: ${transactions.length}');

    for (final line in lines){
      debugPrint(
        'Page: ${line.pageIndex} | '
        'X: ${line.bounds.left.toStringAsFixed(2)} | '
        'Y: ${line.bounds.top.toStringAsFixed(2)} | '
        'Text: ${line.text} | '
      );
    }

    for(final transaction in transactions) {
      debugPrint(transaction.toString());
    }
  }  catch (e, stackTrace) {
    debugPrint('M-Pesa extraction failed: $e');
    debugPrintStack(stackTrace: stackTrace);
  } finally {
    unlockedPdf.dispose();
  }
}

class PdfProcessorScreen extends StatefulWidget {
  const PdfProcessorScreen({super.key});

  @override
  State<PdfProcessorScreen> createState() => _PdfProcessorScreenState();
}

class _PdfProcessorScreenState extends State<PdfProcessorScreen> {
  final TextEditingController _passwordController = TextEditingController();
  String? _selectedFileName;
  String? _selectedFilePath;

  // 1. File Picker Function
  Future<void> _pickPdfFile() async {
    try {
      final PlatformFile? file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );

      if (file != null) {
        setState(() {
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

  // 2. Clickable Action Function
  void _processPdf() async {
    if (_selectedFilePath == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a PDF file first.')),
      );
      return;
    }

    try {
      final password = _passwordController.text.trim();

      final unlockedpdf = await unlockPDF(password, _selectedFilePath!);

      final text = await extractText(unlockedpdf);

      if (!mounted) return;
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to process PDF: $e')));
    }
  }

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print('Password: ${_passwordController.text}');
    return Scaffold(
      appBar: AppBar(
        title: const Text('PDF Picker & Encryptor'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Consumer<MpesaImportViewModel>(
        builder: (context, provider, child) {
          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // PDF Picker Button
                ElevatedButton.icon(
                  onPressed: _pickPdfFile,
                  icon: const Icon(Icons.picture_as_pdf),
                  label: const Text('Pick PDF File'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(16),
                  ),
                ),
                const SizedBox(height: 10),
          
                // Selected File Name Display
                Text(
                  _selectedFileName != null
                      ? 'Selected: $_selectedFileName'
                      : 'No file selected',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontStyle: FontStyle.italic,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 30),
          
                // Password Input Field
                TextField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Enter Password',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock),
                  ),
                ),
                const SizedBox(height: 30),
          
                // Submit / Action Button
                ElevatedButton(
                  onPressed: () async{
                    if (_selectedFilePath == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Please select a PDF file first.')),
                      );
                      return;
                    }

                    // await provider.importStatement(_selectedFilePath!, _passwordController.text);

                    if (provider.errorMessage == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Pdf Statement Extracted successfully')),
                      );
                    } else {
                       ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Error Extracting transaations.')),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(16),
                  ),
                  child: const Text('Process PDF', style: TextStyle(fontSize: 16)),
                ),
              ],
            ),
          );
        }
      ),
    );
  }
}
