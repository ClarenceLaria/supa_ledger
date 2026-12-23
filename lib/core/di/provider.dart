//DI - Dependency Injection
import 'package:provider/provider.dart';
import 'package:flutter/widgets.dart';
import 'package:supa_ledger/core/database/app_database.dart';
import 'package:supa_ledger/features/accounting_period/data/acc_period_repository_impl.dart';
import 'package:supa_ledger/features/accounting_period/data/local/acc_period_local_data_source.dart';
import 'package:supa_ledger/features/accounting_period/domain/acc_period_repository.dart';
import 'package:supa_ledger/features/accounting_period/presentation/accounting_period_form.dart';
import 'package:supa_ledger/features/accounts/data/account_repository_impl.dart';
import 'package:supa_ledger/features/accounts/data/local/account_local_data_source.dart';
import 'package:supa_ledger/features/accounts/domain/account_repository.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/add_account_form.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/charts_of_accounts.dart';
import 'package:supa_ledger/features/mpesa_statement/data/datasources/mpesa_pdf_data_source.dart';
import 'package:supa_ledger/features/mpesa_statement/data/parsers/mpesa_parser.dart';
import 'package:supa_ledger/features/mpesa_statement/data/parsers/mpesa_till_statement_parser.dart';
import 'package:supa_ledger/features/mpesa_statement/data/repositories/mpesa_import_repository_impl.dart';
import 'package:supa_ledger/features/mpesa_statement/domain/repositories/mpesa_import_repository.dart';
import 'package:supa_ledger/features/mpesa_statement/presentation/view_models/mpesa_import_view_model.dart';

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

      //Mpesa statement parser
      Provider(create: (_) => MpesaStatementParser(),),
      Provider(create: (_) => MpesaTillStatementParser(),),
      ProxyProvider2<MpesaStatementParser, MpesaTillStatementParser, MpesaPdfDataSource>(update: (_, parser, tillParser, _) => MpesaPdfDataSource(parser: parser, tillParser: tillParser)),
      ProxyProvider<MpesaPdfDataSource, MpesaImportRepository>(update: (_, datasource, _) => MpesaImportRepositoryImpl(dataSource: datasource)),
      ChangeNotifierProxyProvider<MpesaImportRepository, MpesaImportViewModel>(
        create: (context) => MpesaImportViewModel(repository: context.read<MpesaImportRepository>(),),
        update: (context, repository, viewModel) => viewModel ?? MpesaImportViewModel(repository: repository),
      ),

      //Accounting Period
      ProxyProvider<AppDatabase, AccPeriodLocalDataSource>(update: (context, value, previous) => AccPeriodLocalDataSource(database),),
      ProxyProvider<AccPeriodLocalDataSource, AccPeriodRepository>(update: (context, localDataSource, previous) => AccPeriodRepositoryImpl(localDataSource),),
      ChangeNotifierProvider<AccountingPeriodViewModel>(create: (context) => AccountingPeriodViewModel(context.read<AccPeriodRepository>())..start(),)
    ],
    child: child,
  );
}
