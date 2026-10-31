import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/suffix_text_container.dart';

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
              SuffixTextContainer(bgColor: Colors.black, textColor: Colors.white, text: accountCode),
              Text(
                accountName,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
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
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      "DR",
                      style: TextStyle(
                        fontSize: 1,
                        color: colors.secondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              SuffixTextContainer(bgColor: isActive ? const Color(0xFF8CF0C5) : Colors.red.shade200, textColor: isActive ? colors.secondary : Colors.red.shade900, text: isActive ? "⬤ Active" : "⬤ Not Active"),
            ],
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
