
import 'package:drift/drift.dart';
import 'package:supa_ledger/core/database/tables/account_table.dart';
import 'package:supa_ledger/core/database/tables/account_types_table.dart';
import 'package:supa_ledger/core/database/tables/account_subtypes_table.dart';
import 'package:supa_ledger/core/database/tables/accounting_period.dart';
import 'package:supa_ledger/core/database/tables/audit_logs_table.dart';
import 'package:supa_ledger/core/database/tables/contacts_table.dart';
import 'package:supa_ledger/core/database/tables/imported_mpesa_transaction_table.dart';
import 'package:supa_ledger/core/database/tables/journal_entries_table.dart';
import 'package:supa_ledger/core/database/tables/journal_entry_lines_table.dart';
import 'package:supa_ledger/core/database/tables/mpesa_transaction_table.dart';
import 'package:supa_ledger/core/database/tables/statement_import_batches_table.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [
  AccountTypes,
  AccountSubtypes,
  Accounts,
  AccountingPeriods,
  AuditLogs,
  Contacts,
  ImportedMpesaTransaction,
  JournalEntries,
  JournalEntryLines,
  MpesaTransactions,
  StatementImportBatches,
])
class AppDatabase extends _$AppDatabase{
  AppDatabase() : super(driftDatabase(name: 'supa_ledger'));

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },

    onUpgrade: (m, from, to) async {
      if (from < 2) {}

      if (from < 2) {
        await m.addColumn(
          accounts,
          accounts.postingStatus,
        );
      }

      if (from < 3) {
        await m.createTable(accountingPeriods);
        await m.createTable(auditLogs);
        await m.createTable(contacts);
        await m.createTable(importedMpesaTransaction);
        await m.createTable(journalEntries);
        await m.createTable(journalEntryLines);
        await m.createTable(mpesaTransactions);
        await m.createTable(statementImportBatches);
      }
    },
  );
}