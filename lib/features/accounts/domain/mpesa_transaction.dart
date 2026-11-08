class MpesaTransaction {
  final String receiptNumber;
  final DateTime completionTime;
  final String details;
  final String transactionStatus;

  /// All monetary values are stored in cents.
  final double paidInAmount;
  final double withdrawnAmount;
  final double balanceAmount;

  const MpesaTransaction({
    required this.receiptNumber,
    required this.completionTime,
    required this.details,
    required this.transactionStatus,
    required this.paidInAmount,
    required this.withdrawnAmount,
    required this.balanceAmount,
  });

  double get transactionAmountCents =>
      paidInAmount > 0 ? paidInAmount : withdrawnAmount;

  bool get isMoneyReceived => paidInAmount > 0;

  bool get isMoneyWithdrawn => withdrawnAmount > 0;

  @override
  String toString() {
    return 'MpesaTransaction('
        'receipt: $receiptNumber, '
        'details: $details, '
        'paidIn: $paidInAmount, '
        'withdrawn: $withdrawnAmount, '
        'balance: $balanceAmount'
        ')';
  }
}