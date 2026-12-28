import 'package:drift/drift.dart';

class AccountingPeriods extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get name => text()();

  TextColumn get code => text()();

  DateTimeColumn get startDate => dateTime()();

  DateTimeColumn get endDate => dateTime()();

  TextColumn get status => textEnum<AccountingPeriodStatus>().clientDefault(() => AccountingPeriodStatus.open.name)();

  BoolColumn get isOpeningPeriod => boolean()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  
  DateTimeColumn get lockedAt => dateTime().nullable()();
}

enum AccountingPeriodStatus {open, planned, closed}