import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:supa_ledger/features/accounts/domain/ledger_account.dart';
import 'package:supa_ledger/features/mpesa_statement/presentation/models/mpesa_review_item.dart';
import 'package:supa_ledger/features/mpesa_statement/presentation/models/mpesa_transaction.dart';
import 'package:supa_ledger/features/mpesa_statement/data/parsers/unlock_pdf.dart';
import 'package:supa_ledger/features/mpesa_statement/domain/repositories/mpesa_import_repository.dart';
import 'package:file_picker/file_picker.dart';
import 'package:supa_ledger/widgets/toast.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

class MpesaImportViewModel extends ChangeNotifier{
  final MpesaImportRepository repository;

  MpesaImportViewModel({
    required this.repository,
  });

  final TextEditingController textController = TextEditingController();
  bool _isImporting = false;
  String? _errorMessage;
  List<MpesaTransaction> _transactions = [];

  bool get isImporting => _isImporting;
  String? get errorMessage => _errorMessage;
  List<MpesaTransaction> get transactions => _transactions;

  //pagination
  int _currentPage = 1;
  final int _take = 6;
  int get take => _take;
  int get currentPage => _currentPage; 

  int get totalPages => (reviewTransactions.length / _take).ceil();
  int get transactionCount => reviewTransactions.length;
  bool get hasTransactions => reviewTransactions.isNotEmpty;
  double get totalPaidIn => reviewTransactions.fold(
    0.0,
    (total, transaction) => total + transaction.paidInAmount,
  );
  double get totalWithdrawn => reviewTransactions.fold(
    0.0,
    (total, transaction) => total + transaction.withdrawnAmount,
  );
  double get totalTransactionValue => reviewTransactions.fold(
    0.0,
    (total, transaction) => total + transaction.amount,
  );
  int get missingDescriptionCount => _transactions.where((transaction) => transaction.details == 'Description unavailable',).length;
  DateTime get startingDate => _transactions[_transactions.length-1].completionTime;
  DateTime get endDate => _transactions[0].completionTime;

  List<MpesaReviewItem> get reviewTransactions {
    if (_statementType == 'till') {
      return _tillTxn
          .map(MpesaReviewItem.fromTillTransaction)
          .toList();
    }

    return _transactions
        .map(MpesaReviewItem.fromCustomerTransaction)
        .toList();
  }

  List<MpesaReviewItem> get paginatedReviewTransactions {
    final skip = (_currentPage - 1) * _take;

    return reviewTransactions
        .skip(skip)
        .take(_take)
        .toList();
  } 

  final Set<String> _selectedIds = {};
  Set<String> get selectedIds => Set.unmodifiable(_selectedIds);

  String? _selectedFileName;
  String? _selectedFilePath; 
  String? _selectedFileSize;
  String? _password; 
  String? _fileError; 
  String? _statementType;

  String? get selectedFileName => _selectedFileName;
  String? get selectedFileSize => _selectedFileSize;
  String? get selectedFilePath => _selectedFilePath;
  String? get password => _password;
  String? get fileError => _fileError;
  String? get statementType => _statementType;

  final Map<String, int?> selectedAccounts = {};
  LedgerAccount? _globalExtractionAccount;
  LedgerAccount? get globalExtractionAccount => _globalExtractionAccount;
  
  Future<void> importStatement() async{
    if (_isImporting) return;
    _isImporting = true;
    _errorMessage = null;
    _transactions = [];
    notifyListeners();

    try{
      final unlockedPdf = await unlockPDF(_password!, _selectedFilePath!);

      final extractedTransactions = await repository.extractTransactions(unlockedPdf);

      _transactions = extractedTransactions;
    } catch (error, stackTrace){
      debugPrint('M-Pesa import failed: $error');
      debugPrintStack(stackTrace: stackTrace);

      _errorMessage = 'Unable to extract transactions. '
          'Please check the PDF statement/ Password.';
      notifyListeners();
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

  List<MpesaTillTransaction> _tillTxn = [];
  List<MpesaTillTransaction> get tillTxn => _tillTxn;
   
  Future<void> importTillStatement() async {
    if (_isImporting) return;
    _isImporting = true;
    _errorMessage = null;
    _transactions = [];
    notifyListeners();

    final List<int> pdfBytes = await File(_selectedFilePath!).readAsBytes();
    final pdf = PdfDocument(inputBytes: pdfBytes);

    try{
      final txns = await repository.extractTillTransactions(pdf);
      _tillTxn = txns;
    }catch (error, stackTrace) {
      debugPrint('M-Pesa import failed: $error');
      debugPrintStack(stackTrace: stackTrace);

      _errorMessage = 'Unable to extract transactions.';
    } finally{
      _isImporting = false;
      notifyListeners();
    }
  }

  Future<void> pickPdfFile() async {
    if (_selectedFileName != null) clearPath();
    _selectedFilePath = null;
    _selectedFileName = null;
    _selectedFileSize = null;
    notifyListeners();

    try {
      final PlatformFile? file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );

      if (file != null) {
        int bytes = file.lengthSync() ?? await file.length() ?? 0;
        double sizeInMb = bytes / (1024*1024);

        _selectedFileSize = sizeInMb.toStringAsFixed(2);
        _selectedFileName = file.name;
        _selectedFilePath = file.path;
      }
    } catch (e) {
      _fileError = 'Error picking file: $e';
    } finally {
      notifyListeners();
    }
  }

  void setPassword(String value) {
    _password = value;
    notifyListeners();
  }

  void setStatementType(String value) {
    if(_statementType == value) {_statementType = null;}
    else {_statementType = value;}
    notifyListeners();
  }

  void clearPath() {
    _selectedFilePath = null;
    _selectedFileName = null;
    _selectedFileSize = null;
    _password = null;
    textController.clear();
    resetPagination();
    notifyListeners();
  }

  void previousPage() {
    if (_currentPage <= 1) return;

    _currentPage --;
    notifyListeners();
  }

  void nextPage(int page){
    if(page < 1 || page > totalPages) return;
    _currentPage = page;
    notifyListeners();
  }
  
  void resetPagination() {
    _currentPage = 1;
    notifyListeners();
  }

  @override
  void dispose() {
    textController.dispose();
    super.dispose();
  }

  void toggleTransaction(String id, bool? isChecked){
    if(isChecked == true) {
      _selectedIds.add(id);
    } else {
      _selectedIds.remove(id);
    }
    notifyListeners();
  }

  void selectAccountForTransaction(
    String? transactionId,
    int? accountId,
  ) {
    selectedAccounts[transactionId!] = accountId;
    notifyListeners();
  }

  void setGlobalAccount(LedgerAccount account){
    _globalExtractionAccount = account;

    selectedAccounts.removeWhere((txnId, accountId) => accountId == account.id);
    notifyListeners();
  }
}