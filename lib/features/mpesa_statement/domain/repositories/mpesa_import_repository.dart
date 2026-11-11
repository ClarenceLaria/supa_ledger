
import 'package:pdfrx/pdfrx.dart';
import 'package:supa_ledger/features/accounts/domain/mpesa_transaction.dart';

abstract class MpesaImportRepository {
  Future<List<MpesaTransaction>> extractTransactions(PdfDocument unlockedPdf);
}