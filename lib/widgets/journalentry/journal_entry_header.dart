import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/journalentry/statutory_ledger_match.dart';

class JournalEntryHeader extends StatelessWidget {
  const JournalEntryHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        debugPrint("Main width: $width");
        final isCompact = width < 1100;
        final colors = Theme.of(context).colorScheme;

        return Container(
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: Colors.grey, width: 1)),
          ),
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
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
                    Row(
                      children: [
                        Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(2),
                            side: BorderSide(width: 1, color: colors.secondary),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
                            child: Text(
                              'KENYAN TILL & PAYBILL HUB',
                              style: textTheme.bodySmall?.copyWith(
                                color: colors.secondary,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10,),
                        Text('• Safaricom Daraja v2.0 Compliant')
                      ],
                    ),
                    Text(
                      'Transaction Ingestion & M-PESA Reconciler',
                      style: textTheme.headlineMedium,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Hide-fidelity multi-source ledger pipeline with 256-bit AES PDF '
                      'password decryption and direct KRA eTIMS account mapping.',
                      style: textTheme.bodySmall,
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
                  child: StatutoryLedgerMatch(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
