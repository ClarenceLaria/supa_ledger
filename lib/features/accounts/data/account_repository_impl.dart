import 'package:drift/drift.dart';
import 'package:supa_ledger/core/database/app_database.dart';
import 'package:supa_ledger/features/accounts/data/local/account_local_data_source.dart';
import 'package:supa_ledger/features/accounts/domain/account_repository.dart';
import 'package:supa_ledger/features/accounts/domain/ledger_account.dart';

class AccountRepositoryImpl implements AccountRepository{
  AccountRepositoryImpl(this._localDataSource);

  final AccountLocalDataSource _localDataSource;

  @override
  Stream<List<LedgerAccount>> watchAccounts() {
    return _localDataSource.watchAccounts().map(
      (rows) => rows.map(
        (row) => LedgerAccount(
          id: row.id,
          accountCode: row.accountCode,
          name: row.name,
          accountType: row.accountType,
          subType: row.subType,
          normalBalance: row.normalBalance,
          openingBalanceCents: row.openingBalanceCents,
          currentBalanceCents: row.currentBalanceCents,
          isActive: row.isActive,
          ),
        ).toList(),
      );
  }

  @override
  Future<void> addAccount(LedgerAccount account) async {
    await _localDataSource.insertAccount(
      AccountsCompanion.insert(
        accountCode: account.accountCode,
        name: account.name,
        accountType: account.accountType,
        subType: account.subType,
        normalBalance: account.normalBalance,
        openingBalanceCents: Value(account.openingBalanceCents),
        currentBalanceCents: Value(account.currentBalanceCents),
        isActive: Value(account.isActive),
      )
    );
  }
}