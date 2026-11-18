import 'package:drift/drift.dart';
import 'package:supa_ledger/core/database/tables/statement_import_batches_table.dart';

class ImportedMpesaTransaction extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get batchId => integer().references(StatementImportBatches, #id, onDelete: KeyAction.noAction)();

  TextColumn get receiptNumber => text().unique()();

  DateTimeColumn get transactionDate => dateTime()();

  TextColumn get description => text().nullable()();

  TextColumn get counterParty => text().nullable()();
    
  IntColumn get paidInAmount => integer().nullable().withDefault(const Constant(0))();

  IntColumn get withdrawnAmount => integer().nullable().withDefault(const Constant(0))();

  IntColumn get balanceAmount => integer().nullable().withDefault(const Constant(0))();

  TextColumn get status => textEnum<Status>().clientDefault(() => Status.pending.name)();

  IntColumn get journalEntryId => integer().nullable()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

enum Status {pending, classified, posted, ignored}