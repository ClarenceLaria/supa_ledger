import 'package:drift/drift.dart';

class JournalEntries extends Table{
  IntColumn get id => integer().autoIncrement()();

  TextColumn get entryNumber => text().unique()();

  DateTimeColumn get transactionDate => dateTime()();

  TextColumn get description => text()();

  TextColumn get reference => text().nullable()();

  TextColumn get status => textEnum<JournalEntryStatus>().clientDefault(() => JournalEntryStatus.draft.name)();  
  
  TextColumn get source => textEnum<JournalEntrySouce>().clientDefault(() => JournalEntrySouce.manual.name)();

  IntColumn get debitAmount => integer().withDefault(const Constant(0))();

  IntColumn get creditAmount => integer().withDefault(const Constant(0))();

  DateTimeColumn get postedAt => dateTime().nullable()();

  IntColumn get reversesEntryId => integer().nullable()();

  TextColumn get reversalReason => text().nullable()();

  BoolColumn get isReversed => boolean().withDefault(const Constant(false))();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)(); 
}

enum JournalEntryStatus {draft, posted, voided}

enum JournalEntrySouce {manual, mpesa, system, openingBalance}