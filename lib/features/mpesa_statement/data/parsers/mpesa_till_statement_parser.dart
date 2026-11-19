
import 'package:supa_ledger/features/mpesa_statement/presentation/models/mpesa_transaction.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

class MpesaTillStatementParser {
  // Receipt number at the beginning of a transaction.
  static final RegExp _receiptPattern = RegExp(
    r'^([A-Z0-9]{8,12})(?:\s+(\d{4}-\d{2}-\d{2}))?',
  );

  static final RegExp _datePattern = RegExp(
    r'\d{4}-\d{2}-\d{2}',
  );

  static final RegExp _timePattern = RegExp(
    r'\d{2}:\d{2}:\d{2}',
  );

  // Extracts status, paid-in, withdrawn, balance and
  // any transaction-type text appended to the same line.
  static final RegExp _financialPattern = RegExp(
    r'Completed\s+'
    r'(-?[\d,]+\.\d{2})\s+'
    r'(-?[\d,]+\.\d{2})\s+'
    r'(-?[\d,]+\.\d{2})'
    r'\s*(.*)$',
    caseSensitive: false,
  );

  List<MpesaTillTransaction> parse(
    List<TextLine> extractedLines,
  ) {
    final lines = extractedLines.toList()
      ..sort((a, b) {
        final pageComparison =
            a.pageIndex.compareTo(b.pageIndex);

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

    final anchors = <_TillAnchor>[];

    // Locate transaction beginnings using the receipt column.
    for (final line in lines) {
      if (line.bounds.left >= 70) continue;

      final match = _receiptPattern.firstMatch(
        line.text.trim(),
      );

      if (match == null) continue;

      anchors.add(
        _TillAnchor(
          receiptNumber: match.group(1)!,
          date: match.group(2),
          pageIndex: line.pageIndex,
          y: line.bounds.top,
        ),
      );
    }

    final transactions = <MpesaTillTransaction>[];

    for (var i = 0; i < anchors.length; i++) {
      final current = anchors[i];

      final next = i + 1 < anchors.length
          ? anchors[i + 1]
          : null;

      final rowLines = lines.where((line) {
        if (line.pageIndex != current.pageIndex) {
          return false;
        }

        if (line.bounds.top < current.y - 1) {
          return false;
        }

        if (next != null &&
            next.pageIndex == current.pageIndex &&
            line.bounds.top >= next.y) {
          return false;
        }

        return true;
      }).toList();

      transactions.add(
        _parseTransaction(current, rowLines),
      );
    }

    return transactions;
  }

  MpesaTillTransaction _parseTransaction(
    _TillAnchor anchor,
    List<TextLine> rowLines,
  ) {
    final detailsParts = <String>[];
    final transactionTypeParts = <String>[];
    final otherPartyParts = <String>[];

    final dateTimeParts = <String>[];

    double? paidIn;
    double? withdrawn;
    double? balance;

    String? status;
    String? inlineType;

    String? date = anchor.date;

    for (final line in rowLines) {
      final x = line.bounds.left;
      final y = line.bounds.top;
      final text = line.text.trim();

      if (text.isEmpty) continue;

      // -----------------------------------------
      // RECEIPT COLUMN: X approximately 38
      // -----------------------------------------

      if (x < 70) {
        // Some receipt numbers are split across lines.
        // Only append a short continuation immediately
        // below the receipt number.
        if (y > anchor.y &&
            y <= anchor.y + 8 &&
            RegExp(r'^[A-Z0-9]{1,3}$').hasMatch(text)) {
          anchor.receiptContinuation = text;
        }

        continue;
      }

      // -----------------------------------------
      // COMPLETION DATE/TIME: X approximately 90
      // -----------------------------------------

      if (x >= 70 && x < 130) {
        dateTimeParts.add(text);

        final dateMatch = _datePattern.firstMatch(text);

        if (date == null && dateMatch != null) {
          date = dateMatch.group(0);
        }

        continue;
      }

      // -----------------------------------------
      // DETAILS: X approximately 142
      // -----------------------------------------

      if (x >= 130 && x < 230) {
        final financialMatch =
            _financialPattern.firstMatch(text);

        if (financialMatch != null) {
          // This is a merged line containing both
          // details and financial information.
          final description = text
              .substring(0, financialMatch.start)
              .trim();

          if (description.isNotEmpty) {
            detailsParts.add(description);
          }

          status = 'Completed';

          paidIn = _parseMoney(financialMatch.group(1)!);
          withdrawn = _parseMoney(financialMatch.group(2)!);
          balance = _parseMoney(financialMatch.group(3)!);

          inlineType = financialMatch.group(4)!.trim();

        } else {
          detailsParts.add(text);
        }

        continue;
      }

      // -----------------------------------------
      // STATUS AND AMOUNTS: X approximately 247
      // -----------------------------------------

      if (x >= 230 && x < 440) {
        final financialMatch =
            _financialPattern.firstMatch(text);

        if (financialMatch != null) {
          status = 'Completed';

          paidIn = _parseMoney(financialMatch.group(1)!);
          withdrawn = _parseMoney(financialMatch.group(2)!);
          balance = _parseMoney(financialMatch.group(3)!);

          inlineType = financialMatch.group(4)!.trim();
        }

        continue;
      }

      // -----------------------------------------
      // TRANSACTION TYPE: X approximately 456
      // -----------------------------------------

      if (x >= 440 && x < 500) {
        transactionTypeParts.add(text);
        continue;
      }

      // -----------------------------------------
      // OTHER PARTY: X approximately 508
      // -----------------------------------------

      if (x >= 500) {
        otherPartyParts.add(text);
      }
    }

    // Build the receipt number, including a split fragment.
    final receiptNumber =
        '${anchor.receiptNumber}'
        '${anchor.receiptContinuation ?? ''}';

    // Extract completion time.
    final dateTimeText = dateTimeParts.join(' ');

    final timeMatch = _timePattern.firstMatch(dateTimeText);

    if (date == null || timeMatch == null) {
      throw FormatException(
        'Missing completion date/time for $receiptNumber',
      );
    }

    final completionTime = DateTime.parse(
      '$date ${timeMatch.group(0)}',
    );

    if (paidIn == null ||
        withdrawn == null ||
        balance == null) {
      throw FormatException(
        'Missing financial values for $receiptNumber',
      );
    }

    // The transaction type can begin at the end of
    // the merged financial line.
    final allTypeParts = <String>[
      if (inlineType != null && inlineType.isNotEmpty)
        inlineType,
      ...transactionTypeParts,
    ];

    return MpesaTillTransaction(
      receiptNumber: receiptNumber,
      completionTime: completionTime,
      details: _cleanText(detailsParts.join(' ')),
      transactionStatus: status ?? 'Unknown',
      paidInAmount: paidIn,
      withdrawnAmount: withdrawn,
      balanceAmount: balance,
      transactionType: _cleanText(allTypeParts.join(' ')),
      otherParty: _cleanText(otherPartyParts.join(' ')),
    );
  }

  double _parseMoney(String value) {
    return double.parse(
      value.replaceAll(',', '').trim(),
    );
  }

  String _cleanText(String value) {
    return value
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }
}

class _TillAnchor {
  final String receiptNumber;
  final String? date;
  final int pageIndex;
  final double y;

  String? receiptContinuation;

  _TillAnchor({
    required this.receiptNumber,
    required this.date,
    required this.pageIndex,
    required this.y,
  });
}
