
import 'package:drift/drift.dart';
import 'package:supa_ledger/core/database/tables/account_table.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [Accounts])
class AppDatabase extends _$AppDatabase{
  AppDatabase() : super(driftDatabase(name: 'supa_ledger'));

  @override
  int get schemaVersion => 1;
}