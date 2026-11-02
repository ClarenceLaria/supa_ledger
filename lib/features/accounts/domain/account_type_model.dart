import 'package:supa_ledger/features/accounts/domain/ledger_account.dart';

class AccountTypeModel {
  const AccountTypeModel({
    required this.id,
    required this.codeEnd,
    required this.codeStart,
    required this.name,
    required this.normalBalance,
    required this.isActive,
    required this.accountSubtypes,
    this.description,
    required this.currentBalanceCents,
    required this.openingBalanceCents,
  });

  final int id;
  final int codeStart;
  final int codeEnd;
  final String name;
  final String normalBalance;
  final String? description;
  final bool isActive;
  final List<AccountSubtypeModel> accountSubtypes;
  final int openingBalanceCents;
  final int currentBalanceCents;
}

class AccountSubtypeModel {
  const AccountSubtypeModel({
    required this.id,
    required this.accountTypeId,
    required this.name,
    required this.codeEnd,
    required this.codeStart,
    required this.isActive,
    required this.accounts,
    this.description,
    this.normalBalance,
    required this.currentBalanceCents,
    required this.openingBalanceCents,
  });

  final int id;
  final int accountTypeId;
  final String name;
  final int codeStart;
  final int codeEnd;
  final String? normalBalance;
  final String? description;
  final bool isActive;
  final List<LedgerAccount> accounts;
  final int openingBalanceCents;
  final int currentBalanceCents;
}