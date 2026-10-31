import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:collection/collection.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/add_account_form.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/charts_of_accounts.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/account_form.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/live_ledger_preview.dart';
import 'package:supa_ledger/widgets/chartofaccounts/add_account_popup/progress_indicator.dart';
import 'package:supa_ledger/widgets/chartofaccounts/popup/popup_footer.dart';
import 'package:supa_ledger/widgets/chartofaccounts/popup/popup_header.dart';

class AddAccountPopup extends StatelessWidget {
  const AddAccountPopup({super.key});

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);

    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4),
        side: const BorderSide(color: Colors.grey),
      ),
      clipBehavior: Clip.antiAlias,
      child: SizedBox(
        width: screen.width < 1000 ? screen.width * 0.92 : 1300,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: screen.height * 0.9),
          child: Column(
            children: [
              const PopupHeader(
                title: "Create Ledger Account",
                badgeText: "COA-GEN-KE",
                description:
                    "Configure general ledger properties with automated IFRS normal balance enforcement.",
              ),
              const SizedBox(height: 10),
              ProgressIndicatorWidget(),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Flexible(flex: 3, child: AccountForm()),
                      const SizedBox(width: 10),
                      Flexible(
                        flex: 1,
                        child: Consumer2<AddAccountFormProvider,ChartsOfAccountsViewModel>(
                          builder: (context, provider, chartprovider, child) {
                            final accountType = chartprovider.accountTypesData.firstWhereOrNull((type) => type.id == provider.accountTypeId,);
                            final accountSubtype = chartprovider.accountSubtypesData.firstWhereOrNull((subtype) => subtype.id == provider.accountSubtypeId,);
                            final isLoading = accountType == null || accountSubtype == null;

                            return Skeletonizer(
                              enabled: isLoading,
                              effect: ShimmerEffect(
                                baseColor: Colors.grey.shade300,
                                highlightColor: Colors.grey.shade100,
                                duration: const Duration(seconds: 1)
                              ),
                              child: LiveLedgerPreview(
                                accountCode: isLoading ? '0000' : provider.accountCode.toString(),
                                accountName: isLoading ? '' : provider.accountName,
                                accountType: isLoading ? '' : accountType.name,
                                accountTypeCode: isLoading ? '0000' : accountType.codeStart.toString(),
                                accountSubType: isLoading ? '' : accountSubtype.name,
                                initialBalance: isLoading ? 0 : provider.openingBalanceCents.toDouble(),
                                isActive: provider.isActive,
                                currency: 'KES',
                                exchangeRate: 129,
                                financialStatement: 'Balance Sheet (SOFP)',
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const PopupFooter(),
            ],
          ),
        ),
      ),
    );
  }
}
