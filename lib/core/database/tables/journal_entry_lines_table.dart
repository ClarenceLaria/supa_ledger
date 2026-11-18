import 'package:drift/drift.dart';
import 'package:supa_ledger/core/database/tables/account_table.dart';
import 'package:supa_ledger/core/database/tables/contacts_table.dart';
import 'package:supa_ledger/core/database/tables/journal_entries_table.dart';

class JournalEntryLines extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get journalEntryId => integer().references(JournalEntries, #id, onDelete: KeyAction.restrict)();

  IntColumn get contactId => integer().nullable().references(Contacts, #id, onDelete: KeyAction.restrict)();

  IntColumn get accountId => integer().references(Accounts, #id, onDelete: KeyAction.restrict)();

  TextColumn get description => text().nullable()();

  IntColumn get debitAmount => integer().withDefault(const Constant(0))();

  IntColumn get creditAmount => integer().withDefault(const Constant(0))();

  IntColumn get lineNumber => integer()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  List<String> get customConstraints => [
    'CHECK ("debit_amount" >= 0)',
    'CHECK ("credit_amount" >= 0)',
    'CHECK (("debit_amount" > 0 AND "credit_amount" = 0) OR '
        '("credit_amount" > 0 AND "debit_amount" = 0))'
  ];

  @override
  List<Set<Column>> get uniqueKeys => [
    {journalEntryId, lineNumber},
  ];
}