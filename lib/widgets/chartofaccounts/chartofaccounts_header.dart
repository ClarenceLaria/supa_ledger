
import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/chartofaccounts/chartofaccounts_header_buttons.dart';
import 'package:supa_ledger/widgets/chartofaccounts/chartofaccounts_imports.dart';

class ChartofaccountsHeader extends StatelessWidget {
  const ChartofaccountsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        debugPrint("Main width: $width");
        final isCompact = width < 1100;

        return Container(
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: Colors.grey, width: 1))
          ),
          padding: EdgeInsets.only(bottom: 10),
          width: double.infinity,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Title and description
              Expanded(
                flex: isCompact ? 2 : 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Charts of Accounts & Opening Trial Balance',
                      style: textTheme.headlineMedium,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Text.rich(
                      TextSpan(
                        text:
                            'Establish initial opening balances and configure '
                            'account categories, opening balances must satisfy ',
                        style: textTheme.bodySmall,
                        children: const [
                          TextSpan(
                            text: 'Debit = Credit.',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      maxLines: isCompact ? 2 : 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 12),

              // Import actions receive a finite, constrained width
              Expanded(
                flex: isCompact ? 1 : 2,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: ChartofaccountsImports(),
                ),
              ),

              const SizedBox(width: 12),

              // Header actions
              ChartofaccountsHeaderButtons(),
            ],
          ),
        );
      },
    );
  }
}
