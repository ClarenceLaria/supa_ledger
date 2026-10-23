//DI - Dependency Injection
import 'package:provider/provider.dart';
import 'package:flutter/widgets.dart';
import 'package:supa_ledger/core/database/app_database.dart';
import 'package:supa_ledger/features/accounts/data/account_repository_impl.dart';
import 'package:supa_ledger/features/accounts/data/local/account_local_data_source.dart';
import 'package:supa_ledger/features/accounts/domain/account_repository.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/charts_of_accounts.dart';

Widget provideAppDependencies({required Widget child}) {
  return MultiProvider(
    providers: [
      Provider<AppDatabase>(
        create: (context) => AppDatabase(),
        dispose: (context, database) => database.close(),
      ),
      ProxyProvider<AppDatabase, AccountLocalDataSource>(
        update: (context, database, previous) => AccountLocalDataSource(database),
      ),
      ProxyProvider<AccountLocalDataSource, AccountRepository>(
        update: (context, localDataSource, previous) => AccountRepositoryImpl(localDataSource),
      ),
      ChangeNotifierProvider<ChartsOfAccountsViewModel>(
        create: (context) => 
        ChartsOfAccountsViewModel(context.read()<AccountRepository>(),)..start(),
      ),
    ],
    child: child,
  );
}