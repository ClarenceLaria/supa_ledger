
import 'package:supa_ledger/features/mpesa_statement/presentation/models/mpesa_transaction.dart';
import 'package:supa_ledger/features/mpesa_statement/data/datasources/mpesa_pdf_data_source.dart';
import 'package:supa_ledger/features/mpesa_statement/domain/repositories/mpesa_import_repository.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

class MpesaImportRepositoryImpl implements MpesaImportRepository{
  final MpesaPdfDataSource dataSource;

  MpesaImportRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<List<MpesaTransaction>> extractTransactions(PdfDocument unlockedPdf) async {
    return await dataSource.extractText(unlockedPdf);
  }

  @override
  Future<List<MpesaTillTransaction>> extractTillTransactions(PdfDocument statement) async {
    return await dataSource.extractTillText(statement); 
  }
}