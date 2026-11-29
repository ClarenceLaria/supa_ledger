import 'package:drift/drift.dart';
import 'package:supa_ledger/core/database/app_database.dart';
import 'package:supa_ledger/core/database/tables/account_table.dart';
import 'package:supa_ledger/features/accounts/domain/account_type_model.dart';
import 'package:supa_ledger/features/accounts/domain/charts_of_accounts_model.dart';
import 'package:supa_ledger/features/accounts/domain/ledger_account.dart';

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
    return (_database.select(_database.accounts)
      ..where(
        (acc) =>
            acc.isActive.equals(true) &
            acc.postingStatus.equals(PostingStatus.posted.name),
      )
      ..orderBy([
        (account) => OrderingTerm.asc(account.accountCode),
      ]))
    .watch();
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
  final query = _database.customSelect(
    '''
    SELECT
      COALESCE(SUM(
        CASE
          WHEN COALESCE(
            account_subtypes.normal_balance,
            account_types.normal_balance
          ) = 'Debit'
          AND accounts.opening_balance_cents >= 0
            THEN accounts.opening_balance_cents

          WHEN COALESCE(
            account_subtypes.normal_balance,
            account_types.normal_balance
          ) = 'Credit'
          AND accounts.opening_balance_cents < 0
            THEN -accounts.opening_balance_cents

          ELSE 0
        END
      ), 0) AS opening_debit,

      COALESCE(SUM(
        CASE
          WHEN COALESCE(
            account_subtypes.normal_balance,
            account_types.normal_balance
          ) = 'Credit'
          AND accounts.opening_balance_cents >= 0
            THEN accounts.opening_balance_cents

          WHEN COALESCE(
            account_subtypes.normal_balance,
            account_types.normal_balance
          ) = 'Debit'
          AND accounts.opening_balance_cents < 0
            THEN -accounts.opening_balance_cents

          ELSE 0
        END
      ), 0) AS opening_credit,

      COALESCE(SUM(
        CASE
          WHEN COALESCE(
            account_subtypes.normal_balance,
            account_types.normal_balance
          ) = 'Debit'
          AND accounts.current_balance_cents >= 0
            THEN accounts.current_balance_cents

          WHEN COALESCE(
            account_subtypes.normal_balance,
            account_types.normal_balance
          ) = 'Credit'
          AND accounts.current_balance_cents < 0
            THEN -accounts.current_balance_cents

          ELSE 0
        END
      ), 0) AS closing_debit,

      COALESCE(SUM(
        CASE
          WHEN COALESCE(
            account_subtypes.normal_balance,
            account_types.normal_balance
          ) = 'Credit'
          AND accounts.current_balance_cents >= 0
            THEN accounts.current_balance_cents

          WHEN COALESCE(
            account_subtypes.normal_balance,
            account_types.normal_balance
          ) = 'Debit'
          AND accounts.current_balance_cents < 0
            THEN -accounts.current_balance_cents

          ELSE 0
        END
      ), 0) AS closing_credit,

      COUNT(
        CASE
          WHEN (
            COALESCE(
              account_subtypes.normal_balance,
              account_types.normal_balance
            ) = 'Debit'
            AND accounts.current_balance_cents > 0
          )
          OR (
            COALESCE(
              account_subtypes.normal_balance,
              account_types.normal_balance
            ) = 'Credit'
            AND accounts.current_balance_cents < 0
          )
          THEN accounts.id
        END
      ) AS debit_accounts,

      COUNT(
        CASE
          WHEN (
            COALESCE(
              account_subtypes.normal_balance,
              account_types.normal_balance
            ) = 'Credit'
            AND accounts.current_balance_cents > 0
          )
          OR (
            COALESCE(
              account_subtypes.normal_balance,
              account_types.normal_balance
            ) = 'Debit'
            AND accounts.current_balance_cents < 0
          )
          THEN accounts.id
        END
      ) AS credit_accounts,

      COUNT(accounts.id) AS account_count

    FROM accounts
    INNER JOIN account_subtypes
      ON accounts.account_sub_type_id = account_subtypes.id
    INNER JOIN account_types
      ON account_subtypes.account_type_id = account_types.id
    ''',
    readsFrom: {
      _database.accounts,
      _database.accountSubtypes,
      _database.accountTypes,
    },
  );

  return query.watch().map((rows) {
    final row = rows.single;

    return TrialBalance(
      openingDebitBalance: row.read<int>('opening_debit'),
      openingCreditBalance: row.read<int>('opening_credit'),
      closingDebitBalance: row.read<int>('closing_debit'),
      closingCreditBalance: row.read<int>('closing_credit'),
      debitAccountCount: row.read<int>('debit_accounts'),
      creditAccountCount: row.read<int>('credit_accounts'),
      accountCount: row.read<int>('account_count'),
    );
  });
}

  Stream<List<AccountTypeModel>> watchAccountingEquation() {
    final accountTypeTable = _database.accountTypes;
    final subtypeTable = _database.accountSubtypes;
    final accountTable = _database.accounts;

    final query = _database.select(accountTypeTable).join([
      leftOuterJoin(
        subtypeTable,
        subtypeTable.accountTypeId.equalsExp(accountTypeTable.id),
      ),
      leftOuterJoin(
        accountTable,
        accountTable.accountSubTypeId.equalsExp(subtypeTable.id),
      ),
    ])
      ..where(
        accountTypeTable.name.isIn([
          'Assets',
          'Liabilities',
          'Owners Equity',
        ]),
      )
      ..orderBy([
        OrderingTerm.asc(accountTypeTable.codeStart),
        OrderingTerm.asc(subtypeTable.codeStart),
        OrderingTerm.asc(accountTable.accountCode),
      ]);

    return query.watch().map(_mapAccountTypeRows);
  }

  List<AccountTypeModel> _mapAccountTypeRows(List<TypedResult> rows) {
    final accountTypeTable = _database.accountTypes;
    final subtypeTable = _database.accountSubtypes;
    final accountTable = _database.accounts;

    final typeRows = <int, AccountType>{};
    final subtypeRows = <int, AccountSubtype>{};

    final subtypeIdsByType = <int, List<int>>{};
    final accountsBySubtype = <int, List<LedgerAccount>>{};

    final openingBalanceByType = <int, int>{};
    final currentBalanceByType = <int, int>{};

    final openingBalanceBySubtype = <int, int>{};
    final currentBalanceBySubtype = <int, int>{};

    final processedAccountIds = <int>{};

    for (final row in rows) {
      final accountType = row.readTable(accountTypeTable);

      typeRows.putIfAbsent(accountType.id, () => accountType);

      final subtype = row.readTableOrNull(subtypeTable);
      if (subtype == null) continue;

      subtypeRows.putIfAbsent(subtype.id, () => subtype);

      final subtypeIds = subtypeIdsByType.putIfAbsent(
        accountType.id,
        () => <int>[],
      );

      if (!subtypeIds.contains(subtype.id)) {
        subtypeIds.add(subtype.id);
      }

      final account = row.readTableOrNull(accountTable);

      if (account == null || !processedAccountIds.add(account.id)) {
        continue;
      }

      final opening = account.openingBalanceCents;
      final current = account.currentBalanceCents;

      openingBalanceBySubtype.update(
        subtype.id,
        (total) => total + opening,
        ifAbsent: () => opening,
      );

      currentBalanceBySubtype.update(
        subtype.id,
        (total) => total + current,
        ifAbsent: () => current,
      );

      openingBalanceByType.update(
        accountType.id,
        (total) => total + opening,
        ifAbsent: () => opening,
      );

      currentBalanceByType.update(
        accountType.id,
        (total) => total + current,
        ifAbsent: () => current,
      );

      accountsBySubtype
          .putIfAbsent(subtype.id, () => <LedgerAccount>[])
          .add(
        LedgerAccount(
          id: account.id,
          accountCode: account.accountCode,
          name: account.name,
          accountSubTypeId: account.accountSubTypeId,
          openingBalanceCents: account.openingBalanceCents,
          currentBalanceCents: account.currentBalanceCents,
          isActive: account.isActive,
          syncStatus: account.syncStatus,
          postingStatus: account.postingStatus,
        ),
      );
    }

    final result = typeRows.values.map((type) {
      final subtypeIds =
          subtypeIdsByType[type.id] ?? const <int>[];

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
            accountsBySubtype[subtype.id] ?? const <LedgerAccount>[],
          ),
          openingBalanceCents:
              openingBalanceBySubtype[subtype.id] ?? 0,
          currentBalanceCents:
              currentBalanceBySubtype[subtype.id] ?? 0,
        );
      }).toList();

      return AccountTypeModel(
        id: type.id,
        name: type.name,
        description: type.description,
        codeStart: type.codeStart,
        codeEnd: type.codeEnd,
        isActive: type.isActive,
        normalBalance: type.normalBalance,
        accountSubtypes: List.unmodifiable(subtypes),
        openingBalanceCents: openingBalanceByType[type.id] ?? 0,
        currentBalanceCents: currentBalanceByType[type.id] ?? 0,
      );
    }).toList();

    return List.unmodifiable(result);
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
