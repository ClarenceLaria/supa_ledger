import 'package:flutter/foundation.dart';
import 'package:supa_ledger/features/accounts/domain/mpesa_transaction.dart';
import 'package:supa_ledger/features/mpesa_statement/data/parsers/unlock_pdf.dart';
import 'package:supa_ledger/features/mpesa_statement/domain/repositories/mpesa_import_repository.dart';

class MpesaImportViewModel extends ChangeNotifier{
  final MpesaImportRepository repository;

  MpesaImportViewModel({
    required this.repository,
  });

  bool _isImporting = false;
  String? _errorMessage;
  List<MpesaTransaction> _transactions = [];

  bool get isImporting => _isImporting;
  String? get errorMessage => _errorMessage;
  List<MpesaTransaction> get transactions => _transactions;

  bool get hasTransactions => _transactions.isNotEmpty;
  int get transactionCount => _transactions.length;
  int get missingDescriptionCount => _transactions.where((transaction) => transaction.details == 'Description unavailable',).length;
  double get totalPaidIn => _transactions.fold(0.0, (total, transaction) => total + transaction.paidInAmount);
  double get totalWithdrawn => _transactions.fold(0.0, (total, transaction) => total + transaction.withdrawnAmount);

  Future<void> importStatement(String path, String password) async{
    if (_isImporting) return;
    _isImporting = true;
    _errorMessage = null;
    _transactions = [];
    notifyListeners();

    try{
      final unlockedPdf = await unlockPDF(password, path);

      final extractedTransactions = await repository.extractTransactions(unlockedPdf);

      _transactions = extractedTransactions;
    } catch (error, stackTrace){
      debugPrint('M-Pesa import failed: $error');
      debugPrintStack(stackTrace: stackTrace);

      _errorMessage = 'Unable to extract transactions. '
          'Please check the PDF statement and try again.';
    } finally {
      _isImporting = false;
      notifyListeners();
    }
  }

  void clearImport() {
    if(_isImporting) return;

    _transactions = [];
    _errorMessage = null;
    notifyListeners();
  }
}