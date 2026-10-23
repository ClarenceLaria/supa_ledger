
import 'package:drift/drift.dart';

class Accounts extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get accountCode => text().unique()();

  TextColumn get name => text()();

  TextColumn get accountType => text()(); //Assets, liablities

  TextColumn get subType => text()(); //Current Assets, non-current assets

  TextColumn get normalBalance => text()();

  IntColumn get openingBalanceCents => integer().withDefault(const Constant(0))();

  IntColumn get currentBalanceCents => integer().withDefault(const Constant(0))();

  BoolColumn get isActive => boolean().withDefault(const Constant(true))();

  TextColumn get syncStatus => text().withDefault(const Constant('local'))();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}