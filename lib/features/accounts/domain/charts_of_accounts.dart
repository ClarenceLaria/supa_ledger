import 'package:supa_ledger/features/accounts/domain/account_type_model.dart';
import 'package:supa_ledger/features/accounts/domain/ledger_account.dart';

class ChartsOfAccounts {
  const ChartsOfAccounts({
    required this.accountTypes,
    this.accountSubtypes,
    this.ledgerAccounts,
  });

  final List<AccountTypeModel> accountTypes;
  final List<AccountSubtypeModel>? accountSubtypes;
  final List<LedgerAccount>? ledgerAccounts;
}