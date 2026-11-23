
import 'package:drift/drift.dart';
import 'package:supa_ledger/core/database/tables/account_table.dart';
import 'package:supa_ledger/core/database/tables/account_types_table.dart';
import 'package:supa_ledger/core/database/tables/account_subtypes_table.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [
  AccountTypes,
  AccountSubtypes,
  Accounts,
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
      if (from < 2) {
        // Your original version 1 -> 2 migration
      }

      if (from < 2) {
        // Your new version 1 -> 2 migration
        await m.addColumn(
          accounts,
          accounts.postingStatus,
        );
      }
    },
  );
}