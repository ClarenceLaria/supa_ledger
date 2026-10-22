import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/account_summary_card.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/accounting_path_card.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/preview_header.dart';

class LiveLedgerPreview extends StatelessWidget {
  final String accountCode;
  final String accountType;
  final String accountSubType;
  final String accountName;
  final String currency;
  final String postingCode;
  final String financialStatement;
  final double initialBalance;
  final double exchangeRate;
  final bool isActive;

  const LiveLedgerPreview({
    super.key,
    required this.accountCode,
    required this.accountName,
    required this.accountType,
    required this.accountSubType,
    required this.initialBalance,
    this.currency = 'KES',
    this.exchangeRate = 129,
    required this.postingCode,
    required this.financialStatement,
    this.isActive = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Card(
          child: Column(
            children: [
              PreviewHeader(),
              const SizedBox(height: 12),
              const Divider(height: 1, color: Colors.grey),
              const SizedBox(height: 16),
              Text(
                'Real-time preview of this account row inside the Chart of Accounts table:',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF555B66),
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 14),
              AccountSummaryCard(
                accountCode: accountCode,
                accountName: accountName,
                accountType: accountType,
                accountSubType: accountSubType,
                initialBalance: initialBalance,
                currency: currency,
                exchangeRate: exchangeRate,
                isActive: isActive,
              ),
              const SizedBox(height: 16),
              AccountingPathCard(
                accountType: accountType,
                accountSubType: accountSubType,
                postingCode: postingCode,
                financialStatement: financialStatement,
              ),
              const SizedBox(height: 16,),
              
            ],
          ),
        ),
      ],
    );
  }
}
