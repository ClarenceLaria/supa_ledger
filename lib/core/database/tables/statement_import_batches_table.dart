import 'package:drift/drift.dart';

class StatementImportBatches extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get fileName => text()();

  TextColumn get fileHash => text()(); //checks if this file has ever been extracted using its hashValue

  TextColumn get statementType => textEnum<StatementType>()();

  IntColumn get accountId => integer().nullable()();

  DateTimeColumn get startDate => dateTime()();

  DateTimeColumn get endDate => dateTime()();

  IntColumn get totalTransactions => integer()();

  TextColumn get status => textEnum<ExtractionStatus>()();

  DateTimeColumn get importedAt => dateTime().withDefault(currentDateAndTime)();
}

enum StatementType {till, paybill, personal, pochi}
enum ExtractionStatus {processing, completed, failed}