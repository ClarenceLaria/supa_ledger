import 'package:supa_ledger/core/database/tables/account_table.dart';

class LedgerAccount {
  const LedgerAccount({
    this.id,
    required this.accountCode,
    required this.name,
    required this.accountSubTypeId,
    this.description = '',
    this.currentBalanceCents = 0,
    this.openingBalanceCents = 0,
    this.isActive = true,
    this.syncStatus = 'local',
    required this.postingStatus,
  });

  final int? id;
  final int accountCode;
  final String name;
  final String description;
  final int accountSubTypeId;
  final int openingBalanceCents;
  final int currentBalanceCents;
  final bool isActive;
  final String syncStatus;
  final PostingStatus postingStatus;
}