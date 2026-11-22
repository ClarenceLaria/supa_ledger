import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supa_ledger/features/mpesa_statement/presentation/view_models/mpesa_import_view_model.dart';

class LedgerAccountOption {
  final String id;
  final String code;
  final String name;
  final String accountType;

  const LedgerAccountOption({
    required this.id,
    required this.code,
    required this.name,
    required this.accountType,
  });

  String get displayName => '$code - $name ($accountType)';
}

class GlobalHoldingLedgerAccount extends StatelessWidget {
  const GlobalHoldingLedgerAccount({super.key});

  static const Color _green = Color(0xFF059669);
  static const Color _greenBackground = Color(0xFFECFDF3);
  static const Color _borderColor = Color(0xFFD1E7DD);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Consumer<MpesaImportViewModel>(
      builder: (context, vm, child) {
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
        
                  // Expanded(
                  //   child: _accountDescription(theme),
                  // ),
        
                  const SizedBox(width: 16),
        
                  // SizedBox(
                  //   width: 310,
                  //   child: _accountSelector(context),
                  // ),
        
                  // const SizedBox(width: 8),
        
                  // _editButton(),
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

  Widget _accountDescription(ThemeData theme, MpesaImportViewModel vm) {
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
            _activeBadge(),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          // '${vm.linkedTransactions} extracted transactions will post their '
          'primary cash leg (DR for Inflows / CR for Outflows) '
          'to this single account.',
          style: theme.textTheme.bodySmall?.copyWith(
            color: const Color(0xFF667085),
            fontSize: 11,
          ),
        ),
      ],
    );
  }

  Widget _activeBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 7,
        vertical: 3,
      ),
      decoration: BoxDecoration(
        color: _greenBackground,
        borderRadius: BorderRadius.circular(20),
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
            'Unified Holding Account Active · ',
            // '$linkedTransactions Transactions Linked',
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

  // Widget _accountSelector(BuildContext context) {
  //   return DropdownButtonFormField<LedgerAccountOption>(
  //     initialValue: selectedAccount,
  //     isExpanded: true,
  //     icon: const Icon(Icons.keyboard_arrow_down, size: 18),
  //     decoration: InputDecoration(
  //       isDense: true,
  //       filled: true,
  //       fillColor: const Color(0xFFF9FAFB),
  //       contentPadding: const EdgeInsets.symmetric(
  //         horizontal: 10,
  //         vertical: 10,
  //       ),
  //       border: OutlineInputBorder(
  //         borderRadius: BorderRadius.circular(4),
  //       ),
  //       enabledBorder: OutlineInputBorder(
  //         borderRadius: BorderRadius.circular(4),
  //         borderSide: const BorderSide(
  //           color: Color(0xFFD0D5DD),
  //         ),
  //       ),
  //     ),
  //     hint: const Text(
  //       'Select holding account',
  //       style: TextStyle(fontSize: 11),
  //     ),
  //     selectedItemBuilder: (context) {
  //       return accounts.map((account) {
  //         return Align(
  //           alignment: Alignment.centerLeft,
  //           child: Text(
  //             account.displayName,
  //             maxLines: 1,
  //             overflow: TextOverflow.ellipsis,
  //             style: const TextStyle(
  //               fontSize: 11,
  //               fontWeight: FontWeight.w600,
  //             ),
  //           ),
  //         );
  //       }).toList();
  //     },
  //     items: accounts.map((account) {
  //       return DropdownMenuItem<LedgerAccountOption>(
  //         value: account,
  //         child: Text(
  //           account.displayName,
  //           overflow: TextOverflow.ellipsis,
  //           style: const TextStyle(fontSize: 11),
  //         ),
  //       );
  //     }).toList(),
  //     onChanged: onAccountChanged,
  //   );
  // }

  // Widget _editButton() {
  //   return OutlinedButton(
  //     onPressed: onEditLedger,
  //     style: OutlinedButton.styleFrom(
  //       padding: const EdgeInsets.symmetric(
  //         horizontal: 12,
  //         vertical: 10,
  //       ),
  //       minimumSize: Size.zero,
  //       shape: RoundedRectangleBorder(
  //         borderRadius: BorderRadius.circular(4),
  //       ),
  //     ),
  //     child: const Text(
  //       'Edit GL',
  //       style: TextStyle(fontSize: 11),
  //     ),
  //   );
  // }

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