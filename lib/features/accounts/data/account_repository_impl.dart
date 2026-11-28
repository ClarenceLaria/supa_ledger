import 'package:drift/drift.dart';
import 'package:supa_ledger/core/database/app_database.dart';
import 'package:supa_ledger/core/database/tables/account_table.dart';
import 'package:supa_ledger/features/accounts/data/local/account_local_data_source.dart';
import 'package:supa_ledger/features/accounts/domain/account_repository.dart';
import 'package:supa_ledger/features/accounts/domain/account_type_model.dart';
import 'package:supa_ledger/features/accounts/domain/charts_of_accounts_model.dart';
import 'package:supa_ledger/features/accounts/domain/ledger_account.dart';

class AccountRepositoryImpl implements AccountRepository {
  AccountRepositoryImpl(this._localDataSource);

  final AccountLocalDataSource _localDataSource;

  LedgerAccount _mapAccount(Account row) {
    return LedgerAccount(
      id: row.id,
      accountCode: row.accountCode,
      name: row.name,
      accountSubTypeId: row.accountSubTypeId,
      openingBalanceCents: row.openingBalanceCents,
      currentBalanceCents: row.currentBalanceCents,
      isActive: row.isActive,
      syncStatus: row.syncStatus,
      postingStatus: row.postingStatus,
    );
  }

  @override
  Stream<List<LedgerAccount>> watchAccounts() {
    return _localDataSource.watchAccounts().map(
      (rows) => rows.map(_mapAccount).toList(),
    );
  }

  @override
  Stream<FullHierarchy> watchChartHierarchy() {
    return _localDataSource.watchChartHierarchy().map((rows) {
      final typeRows = <int, AccountType>{};
      final subtypeRows = <int, AccountSubtype>{};

      final subtypeIdsByType = <int, List<int>>{};
      final accountssBySubtype = <int, List<LedgerAccount>>{};

      final openingBalanceByType = <int, int>{};
      final currentBalanceByType = <int, int>{};

      final openingBalanceBySubtype = <int, int>{};
      final currentBalanceBySubtype = <int, int>{};

      for (final row in rows) {
        final type = row.accountType;
        typeRows.putIfAbsent(type.id, () => type);

        final subtype = row.accountSubtype;
        if (subtype == null) continue;

        subtypeRows.putIfAbsent(subtype.id, () => subtype);

        final subtypeIds = subtypeIdsByType.putIfAbsent(type.id, () => <int>[]);

        if (!subtypeIds.contains(subtype.id)) {
          subtypeIds.add(subtype.id);
        }

        final account = row.account;
        if (account != null) {
          accountssBySubtype
              .putIfAbsent(subtype.id, () => <LedgerAccount>[])
              .add(_mapAccount(account));

          openingBalanceBySubtype.update(
            subtype.id,
            (total) => total + account.openingBalanceCents,
            ifAbsent: () => account.openingBalanceCents,
          );

          currentBalanceBySubtype.update(
            subtype.id,
            (total) => total + account.currentBalanceCents,
            ifAbsent: () => account.currentBalanceCents,
          );

          openingBalanceByType.update(
            type.id,
            (total) => total + account.openingBalanceCents,
            ifAbsent: () => account.openingBalanceCents,
          );

          currentBalanceByType.update(
            type.id,
            (total) => total + account.currentBalanceCents,
            ifAbsent: () => account.currentBalanceCents,
          );
        }
      }

      final accountTypes = typeRows.values.map((type) {
        final subtypeIds = subtypeIdsByType[type.id] ?? const <int>[];

        final subtypes = subtypeIds.map((subtypeId) {
          final subtype = subtypeRows[subtypeId]!;

          return AccountSubtypeModel(
            id: subtype.id,
            accountTypeId: subtype.accountTypeId,
            name: subtype.name,
            codeStart: subtype.codeStart,
            codeEnd: subtype.codeEnd,
            normalBalance: subtype.normalBalance,
            description: subtype.description,
            isActive: subtype.isActive,
            accounts: List.unmodifiable(
              accountssBySubtype[subtype.id] ?? const <LedgerAccount>[],
            ),
            currentBalanceCents: currentBalanceBySubtype[subtype.id] ?? 0,
            openingBalanceCents: openingBalanceBySubtype[subtype.id] ?? 0,
          );
        }).toList();

        return AccountTypeModel(
          id: type.id,
          codeStart: type.codeStart,
          codeEnd: type.codeEnd,
          name: type.name,
          normalBalance: type.normalBalance,
          description: type.description,
          isActive: type.isActive,
          accountSubtypes: List.unmodifiable(subtypes),
          currentBalanceCents: currentBalanceByType[type.id] ?? 0,
          openingBalanceCents: openingBalanceByType[type.id] ?? 0,
        );
      }).toList();

      return FullHierarchy(accountTypes: List.unmodifiable(accountTypes));
    });
  }

  @override
  Stream<TrialBalance> watchTrialBalance(){
    return _localDataSource.watchTrialBalance();
  }

  @override
  Stream<List<AccountTypeModel>> watchAccountingEquation(){
    return _localDataSource.watchAccountingEquation();
  } 

  @override
  Future<void> addAccount(LedgerAccount account) async {
    await _localDataSource.insertAccount(
      AccountsCompanion.insert(
        accountCode: account.accountCode,
        name: account.name,
        accountSubTypeId: account.accountSubTypeId,
        openingBalanceCents: Value(account.openingBalanceCents),
        currentBalanceCents: Value(account.currentBalanceCents),
        isActive: Value(account.isActive),
        syncStatus: Value(account.syncStatus),
        postingStatus: Value(account.postingStatus),
      ),
    );
  }

  @override
  Future<void> deleteAccount(int accountId) async {
    await _localDataSource.deleteAccount(accountId);
  }
}
