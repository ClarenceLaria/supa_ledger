import 'package:drift/drift.dart';
import 'package:supa_ledger/core/database/app_database.dart';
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
  Future<void> addAccPeriod(AccountingPeriodTable period) async {
    await _localDataSource.addAccPeriod(
      AccountingPeriodsCompanion.insert(
        name: period.title, 
        code: period.periodCode,
        startDate: period.startDate, 
        endDate: period.endDate, 
        isOpeningPeriod: period.isOpeningPeriod,
        createdAt: Value(period.createdAt),
        status: Value(period.status),
      ),
    );
  }
}