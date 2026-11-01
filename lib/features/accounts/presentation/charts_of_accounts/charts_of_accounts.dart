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

  FullHierarchy? _chartData;
  bool _isLoading = true;
  String? _errorMessage;

  FullHierarchy? get chartData => _chartData;
  List<AccountTypeModel> get accountTypesData => _chartData?.accountTypes ?? const [];
  List<AccountSubtypeModel> get accountSubtypesData => List.unmodifiable(accountTypesData.expand((type) => type.accountSubtypes,),);
  List<LedgerAccount> get accounts => List.unmodifiable(accountSubtypesData.expand((subtype) => subtype.accounts,),);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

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
    super.dispose();
  }
}