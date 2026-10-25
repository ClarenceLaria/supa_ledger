import 'package:flutter/material.dart';
import 'package:supa_ledger/core/database/app_database.dart';
import 'package:supa_ledger/core/database/seeders/account_type_seeder.dart';
import 'package:supa_ledger/core/di/provider.dart';
import 'package:supa_ledger/core/theme.dart';
import 'package:supa_ledger/widgets/entry_point.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final database = AppDatabase();

  await AccountTypeSeeder(database).seed();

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
