import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:supa_ledger/features/mpesa_statement/presentation/models/mpesa_transaction.dart';
import 'package:supa_ledger/features/mpesa_statement/data/parsers/unlock_pdf.dart';
import 'package:supa_ledger/features/mpesa_statement/domain/repositories/mpesa_import_repository.dart';
import 'package:file_picker/file_picker.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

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
  DateTime get startingDate => _transactions[_transactions.length-1].completionTime;
  DateTime get endDate => _transactions[0].completionTime;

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
      _paginatedTransactions = _transactions.take(6).toList();
    } catch (error, stackTrace){
      debugPrint('M-Pesa import failed: $error');
      debugPrintStack(stackTrace: stackTrace);

      _errorMessage = 'Unable to extract transactions. '
          'Please check the PDF statement and try again.';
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

  List<TextLine> _textLines = [];
  List<MpesaTillTransaction> _tillTxn = [];
  List<TextLine> get textLines => _textLines;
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

      for(final txn in txns) {
        print(txn.toString());
      }
      _tillTxn = txns;
      _paginatedTillTransactions = _tillTxn.take(6).toList();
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
    notifyListeners();
  }

  int _currentPage = 1;
  final int _take = 6;
  List<MpesaTransaction> _paginatedTransactions  = [];
  List<MpesaTillTransaction> _paginatedTillTransactions  = [];
  
  int get take => _take;
  int get currentPage => _currentPage; 
  int get totalPages => (_transactions.length/take).ceil();
  List<MpesaTransaction> get paginatedTransactions => _paginatedTransactions;
  List<MpesaTillTransaction> get paginatedTillTransactions => _paginatedTillTransactions;

  void previousPage() {
    if (_currentPage <= 1) return;

    nextPage(_currentPage - 1);
  }

  void nextPage(int page){
    if(page > totalPages) return;
    int skip = (page - 1) * take;
    _currentPage = page;
    _paginatedTransactions = _transactions.skip(skip).take(take).toList();
    notifyListeners();
  }
}