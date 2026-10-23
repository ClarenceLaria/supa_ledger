class LedgerAccount {
  const LedgerAccount({
    this.id,
    required this.accountCode,
    required this.name,
    required this.accountSubTypeId,
    this.currentBalanceCents = 0,
    this.openingBalanceCents = 0,
    this.isActive = true,
    this.syncStatus = 'local',
  });

  final int? id;
  final int accountCode;
  final String name;
  final int accountSubTypeId;
  final int openingBalanceCents;
  final int currentBalanceCents;
  final bool isActive;
  final String syncStatus;
}