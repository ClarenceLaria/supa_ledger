
import 'package:drift/drift.dart';
import 'account_subtypes_table.dart';

class Accounts extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get accountCode => integer()();

  TextColumn get name => text()();

  TextColumn get description => text().nullable()();

  IntColumn get accountSubTypeId => integer().references(AccountSubtypes, #id)(); //Current Assets, non-current assets

  IntColumn get openingBalanceCents => integer().withDefault(const Constant(0))();

  IntColumn get currentBalanceCents => integer().withDefault(const Constant(0))();

  BoolColumn get isActive => boolean().withDefault(const Constant(true))();

  TextColumn get syncStatus => text().withDefault(const Constant('local'))();
  
  TextColumn get postingStatus => textEnum<PostingStatus>().clientDefault(() => PostingStatus.draft.name)();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
  
  @override
  List<Set<Column>> get uniqueKeys => [
    {accountCode},
  ];
}

enum PostingStatus {draft, posted, locked}
