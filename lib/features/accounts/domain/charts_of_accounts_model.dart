import 'package:supa_ledger/features/accounts/domain/account_type_model.dart';

class FullHierarchy{
  const FullHierarchy({
    required this.accountTypes,
  });

  final List<AccountTypeModel> accountTypes;
}

class TrialBalance {
  final int openingDebitBalance;
  final int openingCreditBalance;
  final int? closingDebitBalance;
  final int? closingCreditBalance;
  final int debitAccountCount;
  final int creditAccountCount;
  final int accountCount;
  bool get isOpeningBalanced => openingDebitBalance == openingCreditBalance;
  bool get isClosingingBalanced => closingDebitBalance == closingCreditBalance;

  const TrialBalance({
    required this.openingDebitBalance,
    required this.openingCreditBalance,
    this.closingCreditBalance,
    this.closingDebitBalance,
    required this.creditAccountCount,
    required this.debitAccountCount,
    required this.accountCount,
  });
}