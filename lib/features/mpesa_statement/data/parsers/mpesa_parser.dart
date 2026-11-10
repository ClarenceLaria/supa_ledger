
import 'package:supa_ledger/features/accounts/domain/mpesa_transaction.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';


class MpesaStatementParser {
  // Receipt number followed by transaction date and time.
  static final RegExp _transactionAnchor = RegExp(
    r'^([A-Z0-9]{8,12})\s+'
    r'(\d{4}-\d{2}-\d{2}\s+\d{2}:\d{2}:\d{2})\s*(.*)$',
  );

  // Matches the transaction status and its two monetary values.
  static final RegExp _amountPattern = RegExp(
    r'Completed\s+(-?[\d,]+\.\d{2})\s+([\d,]+\.\d{2})',
    caseSensitive: false,
  );

  /// Converts extracted PDF lines into structured transactions.
  List<MpesaTransaction> parse(List<TextLine> extractedLines) {
    final lines = extractedLines.toList()
      ..sort((a, b) {
        final pageComparison = a.pageIndex.compareTo(b.pageIndex);

        if (pageComparison != 0) {
          return pageComparison;
        }

        final yComparison =
            a.bounds.top.compareTo(b.bounds.top);

        if (yComparison != 0) {
          return yComparison;
        }

        return a.bounds.left.compareTo(b.bounds.left);
      });

    // Find the beginning of every transaction.
    final anchors = <_TransactionAnchor>[];

    for (final line in lines) {
      final match = _transactionAnchor.firstMatch(
        line.text.trim(),
      );

      if (match == null) continue;

      // Receipt/date columns begin around X = 38 in the Safaricom statement.
      if (line.bounds.left > 100) continue;

      anchors.add(
        _TransactionAnchor(
          pageIndex: line.pageIndex,
          y: line.bounds.top,
          receiptNumber: match.group(1)!,
          dateTime: DateTime.parse(match.group(2)!),
          initialDescription: match.group(3)!.trim(),
        ),
      );
    }

    final transactions = <MpesaTransaction>[];

    for (var i = 0; i < anchors.length; i++) {
      final current = anchors[i];

      // The next transaction on the same page marks the end of the current transaction.
      final next = i + 1 < anchors.length
          ? anchors[i + 1]
          : null;

      final transactionLines = lines.where((line) {
        if (line.pageIndex != current.pageIndex) {
          return false;
        }

        if (line.bounds.top < current.y) {
          return false;
        }

        if (next != null &&
            next.pageIndex == current.pageIndex &&
            line.bounds.top >= next.y) {
          return false;
        }

        return true;
      }).toList();

      final transaction = _parseTransaction(
        current,
        transactionLines,
      );

      transactions.add(transaction);
    }

    return transactions;
  }

  MpesaTransaction _parseTransaction(
    _TransactionAnchor anchor,
    List<TextLine> lines,
  ) {
    final descriptionParts = <String>[];

    if (anchor.initialDescription.isNotEmpty) {
      descriptionParts.add(anchor.initialDescription);
    }

    String? status;
    double? signedAmount;
    double? balance;

    for (final line in lines) {
      final text = line.text.trim();

      // Monetary/status column. In the statement it begins around X = 282.
      if (line.bounds.left >= 260) {
        final amountMatch = _amountPattern.firstMatch(text);

        if (amountMatch != null) {
          status = 'Completed';

          signedAmount = _parseMoney(
            amountMatch.group(1)!,
          );

          balance = _parseMoney(
            amountMatch.group(2)!,
          );
        }

        continue;
      }

      // Ignore receipt/date column because its
      // initial description was already extracted.
      if (line.bounds.left < 140) continue;

      // Ignore anything outside the description column.
      if (line.bounds.left >= 260) continue;

      // Additional description fragments.
      if (text.isNotEmpty) {
        descriptionParts.add(text);
      }
    }

    // Some transactions have everything on the
    // receipt/date line, including Completed and amounts.
    final inlineAmountMatch = _amountPattern.firstMatch(
      anchor.initialDescription,
    );

    if (inlineAmountMatch != null) {
      status = 'Completed';

      signedAmount = _parseMoney(
        inlineAmountMatch.group(1)!,
      );

      balance = _parseMoney(
        inlineAmountMatch.group(2)!,
      );

      descriptionParts.clear();

      descriptionParts.add(
        anchor.initialDescription
            .substring(0, inlineAmountMatch.start)
            .trim(),
      );
    }

    if (signedAmount == null || balance == null) {
      throw FormatException(
        'Could not extract monetary values for '
        '${anchor.receiptNumber} on page '
        '${anchor.pageIndex + 1}.',
      );
    }

    final description = descriptionParts
        .where((part) => part.isNotEmpty)
        .join(' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();

    // if (description.isEmpty) {
    //   throw FormatException(
    //     'Missing description for ${anchor.receiptNumber}.',
    //   );
    // }

    return MpesaTransaction(
      receiptNumber: anchor.receiptNumber,
      completionTime: anchor.dateTime,
      details: description.isEmpty ? "Description unavailable" : description,
      transactionStatus: status ?? 'Unknown',

      paidInAmount: signedAmount > 0
          ? signedAmount
          : 0,

      withdrawnAmount: signedAmount < 0
          ? -signedAmount
          : 0,

      balanceAmount: balance,
    );
  }

  /// Converts KES text into double KES without
  /// using floating-point arithmetic.
  double _parseMoney(String value) {
    final normalized = value.replaceAll(',', '').trim();

    final isNegative = normalized.startsWith('-');
    final unsignedValue = isNegative
      ? normalized.substring(1)
      : normalized;

    final parts = unsignedValue.split('.');
    if (parts.length != 2 || parts[1].length != 2) {
    throw FormatException(
      'Invalid monetary value: $value',
    );
  }

    final wholeAmount = int.parse(parts[0]);
    final decimalAmount = int.parse(parts[1]);

    final amount = wholeAmount + decimalAmount/100;

    return isNegative ? -amount : amount;
  }
}

class _TransactionAnchor {
  final int pageIndex;
  final double y;
  final String receiptNumber;
  final DateTime dateTime;
  final String initialDescription;

  const _TransactionAnchor({
    required this.pageIndex,
    required this.y,
    required this.receiptNumber,
    required this.dateTime,
    required this.initialDescription,
  });
}
