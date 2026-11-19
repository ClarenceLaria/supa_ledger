class MpesaTransaction {
  final String receiptNumber;
  final DateTime completionTime;
  final String details;
  final String transactionStatus;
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

  double get transactionAmount =>
      paidInAmount > 0 ? paidInAmount : withdrawnAmount;

  bool get isMoneyReceived => paidInAmount > 0;

  bool get isMoneyWithdrawn => withdrawnAmount > 0;

  bool get hasMissingDescription =>
    details.trim().isEmpty ||
    details == 'Description unavailable';
    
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

class MpesaTillTransaction {
  final String receiptNumber;
  final DateTime completionTime;
  final String details;
  final String transactionStatus;
  final double paidInAmount;
  final double withdrawnAmount;
  final double balanceAmount;
  final String transactionType;
  final String otherParty;

  const MpesaTillTransaction({
    required this.receiptNumber,
    required this.completionTime,
    required this.details,
    required this.transactionStatus,
    required this.paidInAmount,
    required this.withdrawnAmount,
    required this.balanceAmount,
    required this.transactionType,
    required this.otherParty,
  });

  double get transactionAmount =>
      paidInAmount > 0 ? paidInAmount : withdrawnAmount;

  bool get isMoneyReceived => paidInAmount > 0;

  bool get isMoneyWithdrawn => withdrawnAmount > 0;

  bool get hasMissingDescription =>
    details.trim().isEmpty ||
    details == 'Description unavailable';
    
  @override
  String toString() {
    return 'MpesaTillTransaction('
        'receipt: $receiptNumber, '
        'details: $details, '
        'paidIn: $paidInAmount, '
        'withdrawn: $withdrawnAmount, '
        'balance: $balanceAmount, '
        'balance: $transactionType, '
        'balance: $otherParty'
        ')';
  }
}