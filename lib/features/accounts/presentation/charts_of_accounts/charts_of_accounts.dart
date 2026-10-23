import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:supa_ledger/features/accounts/domain/account_repository.dart';
import 'package:supa_ledger/features/accounts/domain/ledger_account.dart';

class ChartsOfAccountsViewModel extends ChangeNotifier {
  ChartsOfAccountsViewModel(this._repository);

  final AccountRepository _repository;

  StreamSubscription<List<LedgerAccount>>? _subscription;

  List<LedgerAccount> _accounts = [];
  bool _isLoading = true;
  String? _errorMessage;

  List<LedgerAccount> get accounts => List.unmodifiable(_accounts);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  void start (){
    if (_subscription != null) return;

    _subscription = _repository.watchAccounts().listen(
      (accounts) {
        _accounts = accounts;
        _isLoading = false;
        _errorMessage = null;
        notifyListeners();
      },
      onError: (Object error) {
        _isLoading = false;
        _errorMessage = 'Could not load accounts: $error';
        notifyListeners();
      },
    );
  }

  Future<void> addAccount (LedgerAccount account) async {
    try {
      _errorMessage = null;
      await _repository.addAccount(account);
    } catch(error) {
      _errorMessage = 'Could not save account: $error';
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