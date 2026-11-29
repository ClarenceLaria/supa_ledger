import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/charts_of_accounts.dart';
import 'package:supa_ledger/features/mpesa_statement/presentation/view_models/mpesa_import_view_model.dart';
import 'package:supa_ledger/widgets/journalentry/parsed_transaction_tbl/global_account_active_badge.dart';
import 'package:supa_ledger/widgets/journalentry/parsed_transaction_tbl/global_account_dropdown.dart';

class GlobalHoldingLedgerAccount extends StatelessWidget {
  const GlobalHoldingLedgerAccount({super.key});

  static const Color _green = Color(0xFF059669);
  static const Color _borderColor = Color(0xFFD1E7DD);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Consumer2<MpesaImportViewModel, ChartsOfAccountsViewModel>(
      builder: (context, mpesaVm, accountVm, child) {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 12,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: _borderColor),
            borderRadius: BorderRadius.circular(5),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _icon(),
        
                  const SizedBox(width: 12),
          
                  Expanded(
                    child: _accountDescription(theme, context, mpesaVm, accountVm),
                  ),
                ],
              );
            },
          ),
        );
      }
    );
  }

  Widget _icon() {
    return Container(
      height: 38,
      width: 38,
      decoration: BoxDecoration(
        color: const Color(0xFFECFDF3),
        border: Border.all(color: const Color(0xFFA7F3D0)),
        borderRadius: BorderRadius.circular(4),
      ),
      child: const Icon(
        Icons.account_balance_outlined,
        color: _green,
        size: 20,
      ),
    );
  }

  Widget _accountDescription(ThemeData theme, BuildContext context, MpesaImportViewModel mpesaVm, ChartsOfAccountsViewModel accountVm) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 5,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            const Text(
              'Global Holding Ledger Account',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: Color(0xFF344054),
              ),
            ),
            GlobalAccountActiveBadge(transactionCount:  mpesaVm.transactionCount.toString()),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Flexible(
              child: Text(
                '${mpesaVm.transactionCount} extracted transactions will post their '
                'primary cash leg (DR for Inflows / CR for Outflows) '
                'to this single account.',
                softWrap: true,
                
                style: theme.textTheme.bodySmall?.copyWith(
                  color: const Color(0xFF667085),
                  fontSize: 11,
                ),
              ),
            ),
            const SizedBox(width: 10),
            SizedBox(
              width: 310,
              child: GlobalAccountDropdown(mpesaVm: mpesaVm, accountVm: accountVm,),
            ),
            const SizedBox(width: 8),
          ],
        ),
      ],
    );
  }
}