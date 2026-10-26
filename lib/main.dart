import 'package:flutter/material.dart';
import 'package:supa_ledger/core/database/app_database.dart';
import 'package:supa_ledger/core/database/seeders/account_subtype_seeder.dart';
import 'package:supa_ledger/core/database/seeders/account_type_seeder.dart';
import 'package:supa_ledger/core/di/provider.dart';
import 'package:supa_ledger/core/theme.dart';
import 'package:supa_ledger/widgets/entry_point.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final database = AppDatabase();

  await AccountTypeSeeder(database).seed();
  await AccountSubtypeSeeder(database).seed();

  final types = await database.select(
  database.accountTypes,
).get();

for (final type in types) {
  print(
    '${type.id}: ${type.name} '
    '${type.codeStart}-${type.codeEnd} '
    '${type.normalBalance}',
  );
}

  runApp(provideAppDependencies(database: database, child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Supa Ledger',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const EntryPoint(),
    );
  }
}
