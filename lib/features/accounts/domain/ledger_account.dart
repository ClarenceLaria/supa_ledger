class LedgerAccount {
  const LedgerAccount({
    this.id,
    required this.accountCode,
    required this.name,
    required this.accountType,
    required this.subType,
    required this.normalBalance,
    this.currentBalanceCents = 0,
    this.openingBalanceCents = 0,
    this.isActive = true,
  });

  final int? id;
  final String accountCode;
  final String name;
  final String accountType;
  final String subType;
  final String normalBalance;
  final int openingBalanceCents;
  final int currentBalanceCents;
  final bool isActive;
}