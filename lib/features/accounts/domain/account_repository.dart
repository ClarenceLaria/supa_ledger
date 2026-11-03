
import 'package:supa_ledger/features/accounts/domain/charts_of_accounts_model.dart';
import 'package:supa_ledger/features/accounts/domain/ledger_account.dart';

abstract interface class AccountRepository {
  Stream<List<LedgerAccount>> watchAccounts();

  Stream<FullHierarchy> watchChartHierarchy();

  Stream<TrialBalance> watchTrialBalance();

  Future<void> addAccount(LedgerAccount account);

  Future<void> deleteAccount(int accountId);
}