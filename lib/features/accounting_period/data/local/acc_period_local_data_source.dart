import 'package:drift/drift.dart';
import 'package:supa_ledger/core/database/app_database.dart';
import 'package:supa_ledger/features/accounting_period/domain/accounting_period.dart';

class AccPeriodLocalDataSource {
  AccPeriodLocalDataSource(this._database);

  final AppDatabase _database;

  Stream<List<AccountingPeriodTable>> watchAccPeriods () {
    final periods = (_database.select(_database.accountingPeriods)..orderBy([
      (period) => OrderingTerm.asc(period.startDate),
    ])).watch();

    return periods.map((periods) {
      return periods.map((period){
        return AccountingPeriodTable(
          id: period.id,
          title: period.name,
          status: period.status, 
          isOpeningPeriod: period.isOpeningPeriod, 
          startDate: period.startDate, 
          endDate: period.endDate, 
          createdAt: period.createdAt,
          lockedAt: period.lockedAt!,
        );
      }).toList();
    });
  }
}