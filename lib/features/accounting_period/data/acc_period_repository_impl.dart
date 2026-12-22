import 'package:supa_ledger/features/accounting_period/data/local/acc_period_local_data_source.dart';
import 'package:supa_ledger/features/accounting_period/domain/acc_period_repository.dart';
import 'package:supa_ledger/features/accounting_period/domain/accounting_period.dart';

class AccPeriodRepositoryImpl implements AccPeriodRepository{
  AccPeriodRepositoryImpl(this._localDataSource);

  final AccPeriodLocalDataSource _localDataSource;

  @override 
  Stream<List<AccountingPeriodTable>> watchAccPeriods(){
    return _localDataSource.watchAccPeriods();
  }

  @override
  Future<void> addAccPeriod(){
    throw Error();
  }
}