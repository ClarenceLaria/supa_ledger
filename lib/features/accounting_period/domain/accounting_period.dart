import 'package:supa_ledger/core/database/tables/accounting_period.dart';

class AccountingPeriodTable {
  final int id;
  final String title;
  final DateTime startDate;
  final DateTime endDate;
  final DateTime createdAt;
  final DateTime lockedAt;
  final AccountingPeriodStatus status;
  final bool isOpeningPeriod;

  const AccountingPeriodTable({
    required this.id,
    required this.title,
    required this.status,
    required this.isOpeningPeriod,
    required this.startDate,
    required this.endDate,
    required this.createdAt,
    required this.lockedAt,
  });
}