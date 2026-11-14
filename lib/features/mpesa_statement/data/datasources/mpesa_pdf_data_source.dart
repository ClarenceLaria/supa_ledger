import 'package:supa_ledger/features/accounts/domain/mpesa_transaction.dart';
import 'package:supa_ledger/features/mpesa_statement/data/parsers/mpesa_parser.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

class MpesaPdfDataSource {
  final MpesaStatementParser parser;

  const MpesaPdfDataSource({
    required this.parser,
  });

  Future<List<MpesaTransaction>> extractText(PdfDocument unlockedPdf) async {
    try {
      PdfTextExtractor extractor = PdfTextExtractor(unlockedPdf);

      final lines = extractor.extractTextLines();

      final transactions = parser.parse(lines);

      return transactions;
    }  catch (e) {
      throw Exception('M-Pesa extraction failed: $e');
    } finally {
      unlockedPdf.dispose();
    }
  }

  Future<List<TextLine>> extractTillText(PdfDocument unlockedPdf) async {
    try {
      PdfTextExtractor extractor = PdfTextExtractor(unlockedPdf);

      final lines = extractor.extractTextLines();

      // final transactions = parser.parse(lines);

      return lines;
    }  catch (e) {
      throw Exception('M-Pesa extraction failed: $e');
    } finally {
      unlockedPdf.dispose();
    }
  }
}