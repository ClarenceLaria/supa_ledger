
import 'package:supa_ledger/features/accounts/domain/ledger_account.dart';

abstract interface class AccountRepository {
  Stream<List<LedgerAccount>> watchAccounts();

  Future<void> addAccount(LedgerAccount account);
}