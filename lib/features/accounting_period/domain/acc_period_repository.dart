import 'package:supa_ledger/features/accounting_period/domain/accounting_period.dart';

abstract interface class AccPeriodRepository {
  Stream<List<AccountingPeriodTable>> watchAccPeriods();
  
  Future<void> addAccPeriod(AccountingPeriodTable period);
}