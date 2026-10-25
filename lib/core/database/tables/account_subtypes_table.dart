import 'package:drift/drift.dart';
import 'account_types_table.dart';

class AccountSubtypes extends Table{
  IntColumn get id => integer().autoIncrement()();

  IntColumn get accountTypeId => integer().references(AccountTypes, #id)();

  TextColumn get name => text()();

  IntColumn get codeStart => integer()();

  IntColumn get codeEnd => integer()();

  TextColumn get normalBalance => text().nullable()();

  TextColumn get description => text().nullable()();

  BoolColumn get isActive => boolean().withDefault(const Constant(true))();

  @override
  List<String> get customConstraints => [
    'CHECK ("code_start" <= "code_end")',
  ];

  @override
  List<Set<Column>> get uniqueKeys => [
    {accountTypeId, name},
  ];
}