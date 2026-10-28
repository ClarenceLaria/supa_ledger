//DI - Dependency Injection
import 'package:provider/provider.dart';
import 'package:flutter/widgets.dart';
import 'package:supa_ledger/core/database/app_database.dart';
import 'package:supa_ledger/features/accounts/data/account_repository_impl.dart';
import 'package:supa_ledger/features/accounts/data/local/account_local_data_source.dart';
import 'package:supa_ledger/features/accounts/domain/account_repository.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/add_account_form.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/charts_of_accounts.dart';

Widget provideAppDependencies({
  required AppDatabase database,
  required Widget child,
}) {
  return MultiProvider(
    providers: [
      //shared db instance
      Provider<AppDatabase>.value(
        value: database,
      ),
      //Data source
      ProxyProvider<AppDatabase, AccountLocalDataSource>(
        update: (context, database, previous) =>
            AccountLocalDataSource(database),
      ),
      // Repository
      ProxyProvider<AccountLocalDataSource, AccountRepository>(
        update: (context, localDataSource, previous) =>
            AccountRepositoryImpl(localDataSource),
      ),
      //ViewModel
      ChangeNotifierProvider<ChartsOfAccountsViewModel>(
        create: (context) =>
            ChartsOfAccountsViewModel(context.read<AccountRepository>())
              ..start(),
      ),

      // Add a Ledger Account
      ChangeNotifierProvider<AddAccountFormProvider>(
        create: (context) => AddAccountFormProvider(),
      ),
    ],
    child: child,
  );
}
