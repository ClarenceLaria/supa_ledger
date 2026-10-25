import 'package:drift/drift.dart';

class AccountTypes extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get codeStart => integer()();
  
  IntColumn get codeEnd => integer()();

  TextColumn get name => text()();

  TextColumn get normalBalance => text()();

  TextColumn get description => text().nullable()();

  BoolColumn get isActive => boolean().withDefault(const Constant(true))();

  @override
  List<String> get customConstraints => [
    'CHECK ("code_start" <= "code_end")',
  ];
}