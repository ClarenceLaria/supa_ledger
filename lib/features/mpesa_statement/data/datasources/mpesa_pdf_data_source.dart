import 'package:flutter/material.dart';
import 'package:supa_ledger/features/mpesa_statement/data/parsers/mpesa_parser.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

class MpesaPdfDataSource {
  final MpesaStatementParser parser;

  const MpesaPdfDataSource({
    required this.parser,
  });

  Future<void> extractText(PdfDocument unlockedPdf) async {
    try {
      PdfTextExtractor extractor = PdfTextExtractor(unlockedPdf);

      final lines = extractor.extractTextLines();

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
}