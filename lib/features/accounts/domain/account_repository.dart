
import 'package:supa_ledger/features/accounts/domain/account_type_model.dart';
import 'package:supa_ledger/features/accounts/domain/charts_of_accounts_model.dart';
import 'package:supa_ledger/features/accounts/domain/ledger_account.dart';

abstract interface class AccountRepository {
  Stream<List<LedgerAccount>> watchAccounts();

  Stream<FullHierarchy> watchChartHierarchy();

  Stream<TrialBalance> watchTrialBalance();

  Stream<List<AccountTypeModel>> watchAccountingEquation();

  Future<void> addAccount(LedgerAccount account);

  Future<void> deleteAccount(int accountId);

  // Future<void> recalculateAccountBalance(int accountId);

  // Future<void> recalculateAllAccountBalance();
}