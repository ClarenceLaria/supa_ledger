import 'package:drift/drift.dart';
import 'package:supa_ledger/core/database/app_database.dart';
import 'package:supa_ledger/features/accounts/domain/account_type_model.dart';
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

  Stream<List<AccountHierarchyRow>> getAccountTypeByName(String searchName){
    final query = _database.select(_database.accountTypes).join([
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
    ]);
    query.where(_database.accountTypes.name.equals(searchName));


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

  Future<void> insertAccount(AccountsCompanion account) {
    return _database.into(_database.accounts).insert(account);
  }

  Future<void> deleteAccount(int accountId) {
    return (_database.delete(
      _database.accounts,
    )..where((account) => account.id.equals(accountId))).go();
  }
}
