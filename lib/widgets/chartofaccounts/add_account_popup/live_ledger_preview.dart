import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/account_summary_card.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/accounting_path_card.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/keyboard_tip.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/preview_header.dart';

class LiveLedgerPreview extends StatefulWidget {
  final String accountCode;
  final String accountType;
  final String accountTypeCode;
  final String accountSubType;
  final String accountName;
  final String currency;
  final String financialStatement;
  final double initialBalance;
  final double exchangeRate;
  final bool isActive;

  const LiveLedgerPreview({
    super.key,
    required this.accountCode,
    required this.accountName,
    required this.accountType,
    required this.accountTypeCode,
    required this.accountSubType,
    required this.initialBalance,
    this.currency = 'KES',
    this.exchangeRate = 129,
    required this.financialStatement,
    this.isActive = true,
  });

  @override
  State<LiveLedgerPreview> createState() => _LiveLedgerPreviewState();
}

class _LiveLedgerPreviewState extends State<LiveLedgerPreview> {
  late bool _isActive;

  @override
  void initState() {
    super.initState();
    _isActive = widget.isActive;
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(2), side: BorderSide(color: Colors.grey, width: 1)),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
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
                  accountCode: widget.accountCode,
                  accountName: widget.accountName,
                  accountType: widget.accountType,
                  accountSubType: widget.accountSubType,
                  initialBalance: widget.initialBalance,
                  currency: widget.currency,
                  exchangeRate: widget.exchangeRate,
                  isActive: widget.isActive,
                ),
                const SizedBox(height: 16),
                AccountingPathCard(
                  accountType: widget.accountType,
                  accountTypeCode: widget.accountTypeCode,
                  accountSubType: widget.accountSubType,
                  postingCode: widget.accountCode,
                  financialStatement: widget.financialStatement,
                ),
                const SizedBox(height: 16,),
                const Divider(color: Colors.grey,),
                 Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Account Status',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            _isActive
                                ? 'Include in active journals'
                                : 'Excluded from active journals',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF606672),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: _isActive,
                      activeTrackColor: const Color(0xFF007A50),
                      activeThumbColor: Colors.white,
                      onChanged: (value) {
                        setState(() => _isActive = value);
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18,),
        const KeyboardTip(),
      ],
    );
  }
}
