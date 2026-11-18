import 'package:drift/drift.dart';

class TaxRates extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get name => text()();

  IntColumn get rateBasisPoints => integer()();

  TextColumn get taxType => text()();

  BoolColumn get isInclusive => boolean()();

  BoolColumn get isActive => boolean().withDefault(const Constant(true))();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}