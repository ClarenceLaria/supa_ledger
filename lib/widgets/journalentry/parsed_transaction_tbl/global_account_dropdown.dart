import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:supa_ledger/features/accounts/domain/ledger_account.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/charts_of_accounts.dart';
import 'package:supa_ledger/features/mpesa_statement/presentation/view_models/mpesa_import_view_model.dart';

class GlobalAccountDropdown extends StatelessWidget {
  final MpesaImportViewModel mpesaVm;
  final ChartsOfAccountsViewModel accountVm;
  
  const GlobalAccountDropdown({
    super.key,
    required this.accountVm,
    required this.mpesaVm,
  });

  @override
  Widget build(BuildContext context) {
    final accounts = accountVm.glAccounts ?? [];
    return Skeletonizer(
      enabled: accountVm.isGlAccountsLoading,
      effect: ShimmerEffect(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            duration: const Duration(seconds: 1),
          ),
      child: DropdownButtonFormField<LedgerAccount>(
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
          return accounts.map((account) {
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
        items: accounts.map((account) {
          return DropdownMenuItem<LedgerAccount>(
            value: account,
            child: Text(
              account.name,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 11),
            ),
          );
        }).toList(),
        onChanged: (value){
          mpesaVm.setGlobalAccount(value!);
        },
      ),
    );
  }
}