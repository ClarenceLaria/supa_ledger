import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:supa_ledger/features/accounting_period/domain/acc_period_repository.dart';
import 'package:supa_ledger/features/accounting_period/domain/accounting_period.dart';

class AccountingPeriodViewModel extends ChangeNotifier{
  AccountingPeriodViewModel(this._repository);

  final AccPeriodRepository _repository;

  StreamSubscription<List<AccountingPeriodTable>>? _periodSubscription;
  List<AccountingPeriodTable>? _accountingPeriods;
  bool _isLoading = false;
  String? _errorMessage;

  List<AccountingPeriodTable>? get accountingPeriod => _accountingPeriods;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Accounting Period Form Variables
  String? _title;

  void start () {
    if(_periodSubscription != null) return;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    _periodSubscription = _repository.watchAccPeriods().listen(
      (period) {
        _accountingPeriods = period;
        _isLoading = false;
        _errorMessage = null;
        notifyListeners();
      },
      onError: (Object error) {
        _isLoading = false;
        _errorMessage = 'Could not load Accounting Periods: $error';
      },
    );
  }
}