import 'package:drift/drift.dart';
import 'package:supa_ledger/core/database/app_database.dart';

class AuditLogs extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get entityType => text()();//journalEntry, Account

  IntColumn get entityId => integer()();

  TextColumn get action => textEnum<Action>()();

  TextColumn get oldValue => text().nullable()();

  TextColumn get newValue => text().nullable()();
  
  IntColumn get performedBy => integer().nullable().references(Account, #id, onDelete: KeyAction.restrict)();

  DateTimeColumn get performedAt => dateTime().withDefault(currentDateAndTime)();
}

enum Action {created, updated, posted, reversed}