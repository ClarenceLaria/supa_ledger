class MpesaTransaction {
  final String receiptNumber;
  final DateTime completionTime;
  final String details;
  final String transactionStatus;

  /// All monetary values are stored in cents.
  final int paidInCents;
  final int withdrawnCents;
  final int balanceCents;

  const MpesaTransaction({
    required this.receiptNumber,
    required this.completionTime,
    required this.details,
    required this.transactionStatus,
    required this.paidInCents,
    required this.withdrawnCents,
    required this.balanceCents,
  });

  int get transactionAmountCents =>
      paidInCents > 0 ? paidInCents : withdrawnCents;

  bool get isMoneyReceived => paidInCents > 0;

  bool get isMoneyWithdrawn => withdrawnCents > 0;

  @override
  String toString() {
    return 'MpesaTransaction('
        'receipt: $receiptNumber, '
        'details: $details, '
        'paidIn: $paidInCents, '
        'withdrawn: $withdrawnCents, '
        'balance: $balanceCents'
        ')';
  }
}