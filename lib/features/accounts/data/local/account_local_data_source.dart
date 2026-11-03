import 'package:drift/drift.dart';
import 'package:supa_ledger/core/database/app_database.dart';
import 'package:supa_ledger/features/accounts/domain/charts_of_accounts_model.dart';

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

  Stream<List<AccountHierarchyRow>> watchChartHierarchy() {
    final query =
        _database.select(_database.accountTypes).join([
          leftOuterJoin(
            _database.accountSubtypes,
            _database.accountSubtypes.accountTypeId.equalsExp(
              _database.accountTypes.id,
            ),
          ),
          leftOuterJoin(
            _database.accounts,
            _database.accounts.accountSubTypeId.equalsExp(
              _database.accountSubtypes.id,
            ),
          ),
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

  Stream<TrialBalance> watchTrialBalance() {
    final accounts = _database.accounts;
    final subtypes = _database.accountSubtypes;
    final types = _database.accountTypes;

    final openingDebit = accounts.openingBalanceCents.sum();
    final openingCredit = accounts.openingBalanceCents.sum();

    final closingDebit = accounts.currentBalanceCents.sum();
    final closingCredit = accounts.currentBalanceCents.sum();

    final debitAccountCount = accounts.id.count();
    final creditAccountCount = accounts.id.count();

    final query =
        _database.selectOnly(accounts).join([
          innerJoin(
            subtypes,
            accounts.accountSubTypeId.equalsExp(_database.accountSubtypes.id),
          ),
          innerJoin(types, subtypes.accountTypeId.equalsExp(types.id)),
        ])..addColumns([
          openingCredit,
          openingDebit,
          closingCredit,
          closingDebit,
          debitAccountCount,
          creditAccountCount,
          accounts.id.count(),
        ]);

    return query.watch().map((rows) {
      final row = rows.single;
      return TrialBalance(
        openingDebitBalance: row.read(openingDebit)!,
        openingCreditBalance: row.read(openingCredit)!,
        closingCreditBalance: row.read(closingCredit),
        closingDebitBalance: row.read(closingDebit),
        creditAccountCount: row.read(creditAccountCount)!,
        debitAccountCount: row.read(debitAccountCount)!,
        accountCount: row.read(accounts.id.count())!,
      );
    });
  }

  Future<void> insertAccount(AccountsCompanion account) {
    return _database.into(_database.accounts).insert(account);
  }

  Future<void> deleteAccount(int accountId) {
    return (_database.delete(
      _database.accounts,
    )..where((account) => account.id.equals(accountId))).go();
  }
}
