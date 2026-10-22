import 'package:flutter/material.dart';

class AccountSummaryCard extends StatelessWidget {
  final String accountCode;
  final String accountName;
  final String accountType;
  final String accountSubType;
  final double initialBalance;
  final String currency;
  final double exchangeRate;
  final bool isActive;

  const AccountSummaryCard({
    super.key,
    required this.accountCode,
    required this.accountName,
    required this.accountType,
    required this.accountSubType,
    required this.initialBalance,
    required this.currency,
    required this.exchangeRate,
    required this.isActive,
  });

  String _formatAmount(double amount) {
    final parts = amount.toStringAsFixed(2).split('.');
    final whole = parts[0].replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => ',',
    );
    return '$whole.${parts[1]}';
  }

  @override
  Widget build(BuildContext context) {
    final usdAmount = initialBalance / exchangeRate;
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFC9CDD5)),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 10,
            runSpacing: 8,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 5,
                  horizontal: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Text(
                  accountCode,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 17,
                  ),
                ),
              ),
              Text(
                accountName,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF101827),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 5,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(accountType, style: const TextStyle(fontSize: 14)),
              const Text('•'),
              Text(
                accountSubType,
                style: const TextStyle(color: Color(0xFF16804F), fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1, color: Colors.grey),
          const SizedBox(height: 12),
          const Text(
            'INITIAL BALANCE',
            style: TextStyle(
              fontSize: 11,
              color: Color(0xFF737781),
              fontWeight: FontWeight.w600,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: 3),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 5,
                  children: [
                    Text(
                      '$currency ${_formatAmount(initialBalance)}',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      "DR",
                      style: TextStyle(
                        fontSize: 13,
                        color: colors.secondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (isActive)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF8CF0C5),
                borderRadius: BorderRadius.circular(3),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.circle, size: 8, color: colors.secondary),
                  SizedBox(width: 5),
                  Text(
                    "Active",
                    style: TextStyle(
                      color: Color(0xFF087C57),
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 3),
          Text(
            '≈ \$${_formatAmount(usdAmount)} USD (Rate: '
            '${exchangeRate.toStringAsFixed(2)})',
            style: const TextStyle(color: Color(0xFF777B83), fontSize: 12),
          ),
        ],
      ),
    );
  }
}
