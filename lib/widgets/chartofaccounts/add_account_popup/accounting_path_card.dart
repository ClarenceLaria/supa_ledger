import 'package:flutter/material.dart';

class AccountingPathCard extends StatelessWidget {
  final String accountType;
  final String accountTypeCode;
  final String accountSubType;
  final String postingCode;
  final String financialStatement;

  const AccountingPathCard({
    super.key,
    required this.accountType,
    required this.accountTypeCode,
    required this.accountSubType,
    required this.postingCode,
    required this.financialStatement,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(14),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'IFRS Accounting Path',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Color(0xFF252B36),
            ),
          ),
          const SizedBox(height: 10),
          _AccountingPathRow(
            label: 'Class:',
            value: '$accountTypeCode - $accountType',
          ),
          _AccountingPathRow(
            label: 'Sub-Class:',
            value: accountSubType,
          ),
          _AccountingPathRow(
            label: 'Posting Code:',
            value: '$postingCode (Leaf Account)',
            valueColor: const Color(0xFF16804F),
          ),
          _AccountingPathRow(
            label: 'Financial Statement:',
            value: financialStatement,
          ),
        ],
      ),
    );
  }
}

class _AccountingPathRow extends StatelessWidget {
  const _AccountingPathRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF505661),
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: valueColor ?? const Color(0xFF303642),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

BoxDecoration _cardDecoration() {
  return BoxDecoration(
    color: Colors.white,
    border: Border.all(color: const Color(0xFFC9CDD5)),
    borderRadius: BorderRadius.circular(2),
  );
  }