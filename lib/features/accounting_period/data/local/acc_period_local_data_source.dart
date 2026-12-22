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

    return periods.map((period) {
      AccountingPeriodTable(
        id: period.id,
        title: title,
        status: status, 
        isOpeningPeriod: isOpeningPeriod, 
        startDate: startDate, 
        endDate: endDate, 
        createdAt: createdAt,
        lockedAt: lockedAt
      );
    });
  }
}