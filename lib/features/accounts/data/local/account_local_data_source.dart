import 'package:drift/drift.dart';
import 'package:supa_ledger/core/database/app_database.dart';

class AccountHierarchyRow {
  const AccountHierarchyRow({
    required this.accountType,
    this.accountSubtype,
    this.account,
  });

  final AccountType accountType;
  final AccountSubtype? accountSubtype;
  final Account? account;
}

class AccountLocalDataSource {
  AccountLocalDataSource(this._database);

  final AppDatabase _database;

  Stream<List<Account>> watchAccounts() {
    return (_database.select(
      _database.accounts,
    )..orderBy([(account) => OrderingTerm.asc(account.accountCode)])).watch();
  }

  Stream<List<AccountHierarchyRow>> watchChartHierarchy () {
    final query = _database.select(_database.accountTypes).join([
      leftOuterJoin(_database.accountSubtypes, _database.accountSubtypes.accountTypeId.equalsExp(_database.accountTypes.id)),
      leftOuterJoin(_database.accounts, _database.accounts.accountSubTypeId.equalsExp(_database.accountSubtypes.id)),
    ])..orderBy([
      OrderingTerm.asc(_database.accountTypes.codeStart),
      OrderingTerm.asc(_database.accountSubtypes.codeStart),
      OrderingTerm.asc(_database.accounts.accountCode),
    ]);

    return query.watch().map(
      (rows) => rows.map((row) {
        return AccountHierarchyRow(
          accountType: row.readTable(_database.accountTypes),
          accountSubtype: row.readTableOrNull(_database.accountSubtypes),
          account: row.readTableOrNull(_database.accounts),
        );
      }).toList(),
    );
  }

  Future<void> insertAccount (AccountsCompanion account) {
    return _database.into(_database.accounts).insert(account);
  }

  Future<void> deleteAccount (int accountId) {
    return (_database.delete(_database.accounts)..where((account) => account.id.equals(accountId))).go();
  }
}
