import 'package:drift/drift.dart';

class MpesaTransactions extends Table {
  IntColumn get id => integer().autoIncrement()();
  
  TextColumn get receiptNumber => text()();

  DateTimeColumn get completionTime => dateTime()();

  TextColumn get details => text()();

  TextColumn get transactionStatus => text()();

  RealColumn get paidInAmount => real().nullable()();

  RealColumn get withdrawnAmount => real().nullable()();

  RealColumn get balanceAmount => real()();
  
  TextColumn get transactionType => text().nullable()();

  TextColumn get otherParty => text().nullable()();

  TextColumn get source => textEnum<MpesaTransactionSource>()();

  DateTimeColumn get savedAt => dateTime().withDefault(currentDateAndTime)();
}

enum MpesaTransactionSource {till, paybill, pochi, phone}