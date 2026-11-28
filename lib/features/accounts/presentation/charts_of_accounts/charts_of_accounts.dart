import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:supa_ledger/features/accounts/domain/account_repository.dart';
import 'package:supa_ledger/features/accounts/domain/account_type_model.dart';
import 'package:supa_ledger/features/accounts/domain/charts_of_accounts_model.dart';
import 'package:supa_ledger/features/accounts/domain/ledger_account.dart';

class ChartsOfAccountsViewModel extends ChangeNotifier {
  ChartsOfAccountsViewModel(this._repository);

  final AccountRepository _repository;

  StreamSubscription<FullHierarchy>? _subscription;
  
  StreamSubscription<TrialBalance>? _trialBalanceSubscription;
  TrialBalance? _trialBalance;
  bool _isTrialBalanceLoading = true;
  String? _trialBalanceError;

  TrialBalance? get trialBalance => _trialBalance;
  bool get isTrialBalanceLoading => _isTrialBalanceLoading;
  String? get trialBalanceError => _trialBalanceError;

  FullHierarchy? _chartData;
  bool _isLoading = true;
  String? _errorMessage;

  FullHierarchy? get chartData => _chartData;
  List<AccountTypeModel> get accountTypesData => _chartData?.accountTypes ?? const [];
  List<AccountSubtypeModel> get accountSubtypesData => List.unmodifiable(accountTypesData.expand((type) => type.accountSubtypes,),);
  List<LedgerAccount> get accounts => List.unmodifiable(accountSubtypesData.expand((subtype) => subtype.accounts,),);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;


  StreamSubscription<List<AccountTypeModel>>? _accountingEquationSubscription;
  List<AccountTypeModel> _accountingEquation = [];
  bool _isAccountingEquationLoading = false;
  String? _accountingEquationError;

  List<AccountTypeModel> get accountingEquation => List.unmodifiable(_accountingEquation);
  bool get isAccountingEquationLoading => _isAccountingEquationLoading;
  String? get accountingEquationError => _accountingEquationError;
  AccountTypeModel? get assetsAccountType => _findAccountingtype('Assets');
  AccountTypeModel? get liabilitiesAccountType => _findAccountingtype('Liabilities');
  AccountTypeModel? get equityAccountType => _findAccountingtype('Owners Equity');

  int get totalAssetsCents => assetsAccountType?.currentBalanceCents ?? 0;
  int get totalLiabilitiesCents => liabilitiesAccountType?.currentBalanceCents ?? 0;
  int get totalEquityCents => equityAccountType?.currentBalanceCents ?? 0;

  int get liabilitiesAndEquityCents => totalLiabilitiesCents + totalEquityCents;
  int get accountingEqtnDifference => totalAssetsCents - liabilitiesAndEquityCents;
  
  StreamSubscription<List<LedgerAccount>>? _glAccountsSubscription;
  List<LedgerAccount>? _glAccounts;
  String? _glAccountsError;
  bool? _isGlAccountsLoading;
  
  List<LedgerAccount>? get glAccounts => _glAccounts;
  String? get glAccountsError => _glAccountsError;
  bool? get isGlAccountsLoading => _isGlAccountsLoading;

  void fetchGLAccounts() async {
    if(_glAccountsSubscription != null) return;

    _isGlAccountsLoading = true;
    _glAccountsError = null;
    notifyListeners();

    _glAccountsSubscription = _repository.watchAccounts().listen(
      (acc){
        _glAccounts = acc;
        _isGlAccountsLoading = false;
        _glAccountsError = null;
      notifyListeners();
        notifyListeners();
      },
      onError: (Object error) {
        _isGlAccountsLoading = false;
        _glAccountsError = 'Failed to fetch General Ledger Accounts $error';
        notifyListeners();
      },
    );
  }

  AccountTypeModel? _findAccountingtype(String name) {
    for(final accountType in accountingEquation) {
      if(accountType.name.toLowerCase() == name.toLowerCase()) {
        return accountType;
      }
    }
    return null;
  }

  void start (){
    if (_subscription != null) return;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    _subscription = _repository.watchChartHierarchy().listen(
      (hierachy) {
        _chartData = hierachy;
        _isLoading = false;
        _errorMessage = null;
        notifyListeners();
      },
      onError: (Object error) {
        _isLoading = false;
        _errorMessage = 'Could not load charts of accounts: $error';
        notifyListeners();
      },
    );
    startTrialBalance();
    startAccountingEquation();
    fetchGLAccounts();
  }

  void startTrialBalance() {
    if (_trialBalanceSubscription != null) return;

    _isTrialBalanceLoading = true;
    _trialBalanceError = null;
    notifyListeners();

    _trialBalanceSubscription = _repository.watchTrialBalance().listen(
      (summary) {
        _trialBalance = summary;
        _isTrialBalanceLoading = false;
        _trialBalanceError = null;
        notifyListeners();
      },
      onError: (Object error) {
        _isTrialBalanceLoading = false;
        _trialBalanceError = 'Could not load trial balance: $error';
        notifyListeners();
      }
    );
  }

  void startAccountingEquation() {
    if (_accountingEquationSubscription != null) return;

    _isAccountingEquationLoading = true;
    _accountingEquationError = null;
    notifyListeners();

    _accountingEquationSubscription =
        _repository.watchAccountingEquation().listen(
      (accountTypes) {
        _accountingEquation = accountTypes;
        _isAccountingEquationLoading = false;
        _accountingEquationError = null;
        notifyListeners();
      },
      onError: (Object error) {
        _isAccountingEquationLoading = false;
        _accountingEquationError = 'Could not load accounting equation: $error';
        notifyListeners();
      },
    );
  }

  Future<void> addAccount (LedgerAccount account) async {
    if (account.name.trim().isEmpty || account.openingBalanceCents == 0) {
      _errorMessage = "Account Name and Opening Balance are Required";
      return;
    }

    try {
      _errorMessage = null;
      await _repository.addAccount(account);
    } catch(error) {
      _errorMessage = 'Could not save account: $error';
      notifyListeners();
      rethrow;
    }
  }

  Future<void> deleteAccount (int accountId) async {
    try{
      _errorMessage = null;
      await _repository.deleteAccount(accountId);
    } catch (error) {
      _errorMessage = 'Could not delete account: $error';
      notifyListeners();
      rethrow;
    }
  }



  @override
  void dispose() {
    _subscription?.cancel();
    _trialBalanceSubscription?.cancel();
    _accountingEquationSubscription?.cancel();
    super.dispose();
  }
}