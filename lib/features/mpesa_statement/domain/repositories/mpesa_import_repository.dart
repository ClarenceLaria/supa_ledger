
import 'package:supa_ledger/features/accounts/domain/mpesa_transaction.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

abstract class MpesaImportRepository {
  Future<List<MpesaTransaction>> extractTransactions(PdfDocument unlockedPdf);
  Future<List<MpesaTillTransaction>> extractTillTransactions(PdfDocument unlockedPdf);
}