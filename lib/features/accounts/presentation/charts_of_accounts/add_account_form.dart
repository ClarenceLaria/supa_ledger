import 'package:drift/drift.dart';
import 'package:flutter/material.dart';
import 'package:supa_ledger/core/database/app_database.dart';
import 'package:supa_ledger/core/database/tables/account_table.dart';
import 'package:supa_ledger/widgets/toast.dart';

class AddAccountFormProvider extends ChangeNotifier {
  final _database = AppDatabase();

  int _currentStep = 0;

  int get currentStep => _currentStep;

  int accountTypeId = 0;
  int accountSubtypeId = 0;
  int accountCode = 0;
  String accountName = '';
  String description = '';
  int openingBalanceCents = 0;
  bool isActive = true;
  String syncStatus = 'local';
  String postingStatus = 'draft';
  String? selectedSubtypeNormal = '';

  String? _errorMessage = '';
  String? get errorMessage => _errorMessage;

  final Map<int, bool> _completedSteps = {};
  Map<int, bool> get completedSteps => Map.unmodifiable(_completedSteps);

  // Step 0: Account type
  bool validateStep0() => accountTypeId > 0;

  // Step 1: Account subtype
  bool validateStep1() => accountSubtypeId > 0;

  // Step 2: Account specifications
  bool validateStep2() => accountName.trim().isNotEmpty;

  void setAccountType(int id) {
    if (accountTypeId == id) return;

    accountTypeId = id;
    accountSubtypeId = 0;

    // A change to an earlier selection invalidates later steps.
    _completedSteps.remove(1);
    _completedSteps.remove(2);

    if (_currentStep > 0) _currentStep = 0;

    notifyListeners();
  }

  void setAccountSubtype(int id) {
    accountSubtypeId = id;
    _completedSteps.remove(1);
    _completedSteps.remove(2);
    notifyListeners();
  }

  void setAccountName(String value) {
    accountName = value;
    notifyListeners();
  }

  void setDescription(String value) {
    description = value;
    notifyListeners();
  }

  void setOpeningBalanceCents(String value) {
    String cleanedValue = value.replaceAll(RegExp(r'[^\d]'), '');
    openingBalanceCents = int.parse(cleanedValue);
    notifyListeners();
  }

  void setAccountCode(int subtypeId) async {
    accountCode = await generateCode(subtypeId);
    notifyListeners();
  }

  void setIsActive(bool value) {
    isActive = value;
    notifyListeners();
  }

  void previousStep() {
    if (_currentStep > 0) {
      _currentStep--;
      notifyListeners();
    }
  }

  void goToStep(int step) {
    if (step >= 0 && step <= 2) {
      _currentStep = step;
      notifyListeners();
    }
  }

  Future<int> generateCode(int subtypeId) async {

    final query = _database.select(_database.accountSubtypes).join([
      leftOuterJoin(
        _database.accounts,
        _database.accounts.accountSubTypeId.equalsExp(
          _database.accountSubtypes.id,
        ),
      ),
    ])..where(_database.accountSubtypes.id.equals(subtypeId));

    final rows = await query.get();
    if (rows.isEmpty) {
      throw StateError('Account subtype with ID $subtypeId not found');
    }

    final subtype = rows.first.readTable(_database.accountSubtypes);
    selectedSubtypeNormal = subtype.normalBalance;
    var maxCode = 0;

    for (final row in rows) {
      final account = row.readTableOrNull(_database.accounts);

      if (account != null && account.accountCode > maxCode) {
        // checks for the greatest Account code
        maxCode = account.accountCode;
      }
    }

    final generatedCode = maxCode == 0 ? subtype.codeStart + 10 : maxCode + 10;

    if (generatedCode > subtype.codeEnd) {
      throw StateError(
        'No Account codes remaining for subtype ${subtype.name}. '
        'Allowed range: ${subtype.codeStart}-${subtype.codeEnd}.',
      );
    }

    return generatedCode;
  }

  void resetForm() {
    _currentStep = 0;
    accountTypeId = 0;
    accountSubtypeId = 0;
    accountName = '';
    description = '';
    openingBalanceCents = 0;
    isActive = true;
    syncStatus = 'local';
    _completedSteps.clear();
    notifyListeners();
  }

  Future<void> submit(BuildContext context) async {

    if (accountName.trim().isEmpty) {
      toast(context, isError: true, text: "Account Name is Required");
      return;
    }

    try {
      final accountEntry = AccountsCompanion.insert(
        accountCode: accountCode,
        name: accountName,
        accountSubTypeId: accountSubtypeId,
        description: Value(description),
        isActive: Value(isActive),
        syncStatus: Value('local'),
        postingStatus: Value(PostingStatus.posted),
        openingBalanceCents: Value(openingBalanceCents),
        currentBalanceCents: Value(openingBalanceCents),
      );

      await _database.into(_database.accounts).insert(accountEntry);

      resetForm();
      Navigator.pop(context);
      toast(context,text: "Account Created Successfully");
    } catch (e) {
      toast(context, isError: true, text: "Failed to create Account $e");
    }
  }

  Future<void> deleteAccount (int accountId, BuildContext context) async {
    final existingAccount = await (_database.select(_database.accounts)..where((account) => account.id.equals(accountId))).getSingleOrNull();
    if(existingAccount == null) {
      toast(context, isError: true, text: "Account Does Not Exist");
      return;
    }

    try {
      await (_database.delete(_database.accounts)..where((account) => account.id.equals(accountId)));
      toast(context, isError: false, text: "Account Deleted Successfully");
    } catch (e) {
      toast(context, isError: true, text: "Failed to delete Account: $e");
    }
  }
}
