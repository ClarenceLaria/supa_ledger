import 'package:drift/drift.dart';

class AccountingPeriods extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get name => text()();

  DateTimeColumn get startDate => dateTime()();

  DateTimeColumn get endDate => dateTime()();

  TextColumn get status => textEnum<AccountingPeriodStatus>().clientDefault(() => AccountingPeriodStatus.open.name)();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

enum AccountingPeriodStatus {open, closed}