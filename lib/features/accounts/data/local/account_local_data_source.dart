import 'package:drift/drift.dart';
import 'package:supa_ledger/core/database/app_database.dart';

class AccountLocalDataSource {
  AccountLocalDataSource(this._database);

  final AppDatabase _database;

  Stream<List<Account>> watchAccounts() {
    return (_database.select(
      _database.accounts,
    )..orderBy([(account) => OrderingTerm.asc(account.accountCode)])).watch();
  }

  Future<void> insertAccount (AccountsCompanion account) {
    return _database.into(_database.accounts).insert(account);
  } 
}
