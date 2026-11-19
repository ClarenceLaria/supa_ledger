import 'package:supa_ledger/features/mpesa_statement/presentation/models/mpesa_transaction.dart';
import 'package:supa_ledger/features/mpesa_statement/data/parsers/mpesa_parser.dart';
import 'package:supa_ledger/features/mpesa_statement/data/parsers/mpesa_till_statement_parser.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

class MpesaPdfDataSource {
  final MpesaStatementParser? parser;
  final MpesaTillStatementParser? tillParser;

  const MpesaPdfDataSource({
    this.parser,
    this.tillParser,
  });

  Future<List<MpesaTransaction>> extractText(PdfDocument unlockedPdf) async {
    try {
      PdfTextExtractor extractor = PdfTextExtractor(unlockedPdf);

      final lines = extractor.extractTextLines();

      final transactions = parser?.parse(lines);

      return transactions!;
    }  catch (e) {
      throw Exception('M-Pesa extraction failed: $e');
    } finally {
      unlockedPdf.dispose();
    }
  }

  Future<List<MpesaTillTransaction>> extractTillText(PdfDocument unlockedPdf) async {
    try {
      PdfTextExtractor extractor = PdfTextExtractor(unlockedPdf);

      final lines = extractor.extractTextLines();

      final transactions = tillParser?.parse(lines);

      return transactions!;
    }  catch (e) {
      throw Exception('M-Pesa Till extraction failed: $e');
    } finally {
      unlockedPdf.dispose();
    }
  }
}