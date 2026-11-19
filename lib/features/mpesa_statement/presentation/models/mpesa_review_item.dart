import 'package:supa_ledger/features/mpesa_statement/presentation/models/mpesa_transaction.dart';

class MpesaReviewItem {
  final String receiptNumber;
  final DateTime completionTime;
  final String details;
  final String transactionStatus;
  final double paidInAmount;
  final double withdrawnAmount;
  final double balanceAmount;

  // Till-specific information
  final String? transactionType;
  final String? otherParty;
  final bool isTillTransaction;

  const MpesaReviewItem({
    required this.receiptNumber,
    required this.completionTime,
    required this.details,
    required this.transactionStatus,
    required this.paidInAmount,
    required this.withdrawnAmount,
    required this.balanceAmount,
    this.transactionType,
    this.otherParty,
    this.isTillTransaction = false,
  });

  double get amount =>
      paidInAmount > 0 ? paidInAmount : withdrawnAmount;

  bool get isMoneyReceived => paidInAmount > 0;

  bool get isMoneyWithdrawn => withdrawnAmount > 0;

  bool get hasMissingDescription =>
      details.trim().isEmpty ||
      details == 'Description unavailable';

  String get id => '$receiptNumber-${completionTime.millisecondsSinceEpoch}';

  factory MpesaReviewItem.fromCustomerTransaction(
    MpesaTransaction transaction,
  ) {
    return MpesaReviewItem(
      receiptNumber: transaction.receiptNumber,
      completionTime: transaction.completionTime,
      details: transaction.details,
      transactionStatus: transaction.transactionStatus,
      paidInAmount: transaction.paidInAmount,
      withdrawnAmount: transaction.withdrawnAmount,
      balanceAmount: transaction.balanceAmount,
    );
  }

  factory MpesaReviewItem.fromTillTransaction(
    MpesaTillTransaction transaction,
  ) {
    return MpesaReviewItem(
      receiptNumber: transaction.receiptNumber,
      completionTime: transaction.completionTime,
      details: transaction.details,
      transactionStatus: transaction.transactionStatus,
      paidInAmount: transaction.paidInAmount,
      withdrawnAmount: transaction.withdrawnAmount,
      balanceAmount: transaction.balanceAmount,
      transactionType: transaction.transactionType,
      otherParty: transaction.otherParty,
      isTillTransaction: true,
    );
  }
}