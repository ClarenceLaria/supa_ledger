import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supa_ledger/features/accounts/domain/ledger_account.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/charts_of_accounts.dart';
import 'package:supa_ledger/features/mpesa_statement/presentation/view_models/mpesa_import_view_model.dart';

class GlobalHoldingLedgerAccount extends StatelessWidget {
  const GlobalHoldingLedgerAccount({super.key});

  static const Color _green = Color(0xFF059669);
  static const Color _greenBackground = Color(0xFFECFDF3);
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
              final compact = constraints.maxWidth < 850;
        
              if (compact) {
                return _buildCompactLayout(context);
              }
        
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
            _activeBadge(mpesaVm.transactionCount.toString()),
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
              child: _accountSelector(context, mpesaVm, accountVm),
            ),
            const SizedBox(width: 8),
  
            _editButton(),
          ],
        ),
      ],
    );
  }

  Widget _activeBadge(String transactionCount) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 7,
        vertical: 3,
      ),
      decoration: BoxDecoration(
        color: _greenBackground,
        borderRadius: BorderRadius.circular(2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.circle,
            size: 7,
            color: _green,
          ),
          const SizedBox(width: 5),
          Text(
            'Unified Holding Account Active · '
            '$transactionCount Transactions Linked',
            style: const TextStyle(
              color: Color(0xFF047857),
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _accountSelector(BuildContext context, MpesaImportViewModel mpesaVm, ChartsOfAccountsViewModel accountVm) {
    return DropdownButtonFormField<LedgerAccount>(
      initialValue: mpesaVm.globalExtractionAccount,
      isExpanded: true,
      icon: const Icon(Icons.keyboard_arrow_down, size: 18),
      decoration: InputDecoration(
        isDense: true,
        filled: true,
        fillColor: const Color(0xFFF9FAFB),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 10,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(
            color: Color(0xFFD0D5DD),
          ),
        ),
      ),
      hint: const Text(
        'Select holding account',
        style: TextStyle(fontSize: 11),
      ),
      selectedItemBuilder: (context) {
        return accountVm.accounts.map((account) {
          return Align(
            alignment: Alignment.centerLeft,
            child: Text(
              account.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          );
        }).toList();
      },
      items: accountVm.accounts.map((account) {
        return DropdownMenuItem<LedgerAccount>(
          value: account,
          child: Text(
            account.name,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 11),
          ),
        );
      }).toList(),
      onChanged: (value){},
    );
  }

  Widget _editButton() {
    return OutlinedButton(
      onPressed: (){},
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 10,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(2),
        ),
      ),
      child: const Text(
        'Edit GL',
        style: TextStyle(fontSize: 11),
      ),
    );
  }

  Widget _buildCompactLayout(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _icon(),
            const SizedBox(width: 10),
            // Expanded(child: _accountDescription(Theme.of(context))),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            // Expanded(child: _accountSelector(context)),
            // const SizedBox(width: 8),
            // _editButton(),
          ],
        ),
      ],
    );
  }
}