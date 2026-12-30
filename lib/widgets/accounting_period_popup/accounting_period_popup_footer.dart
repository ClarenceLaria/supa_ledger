import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supa_ledger/features/accounting_period/presentation/accounting_period_form.dart';

class AccountingPeriodPopupFooter extends StatelessWidget {
  const AccountingPeriodPopupFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AccountingPeriodViewModel>(
      builder: (context, provider, child) {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(2),
          ),
          child: Row(
            children: [
              // Logged operator information
              const Icon(Icons.verified_outlined, size: 18, color: Colors.grey),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Logged Operator: Kamau W. (Lead CFO) • Token Auth Verified',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey,
                  ),
                ),
              ),
        
              const SizedBox(width: 15),
        
              // Export Audit Log
              OutlinedButton(
                onPressed: () {},
                child: const Text('Export Period Audit Log'),
              ),
        
              const SizedBox(width: 10),
        
              // Cancel
              TextButton(onPressed: () {}, child: const Text('Cancel')),
        
              const SizedBox(width: 10),
        
              // Save Changes
              FilledButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.auto_awesome_outlined, size: 18),
                label: Text(provider.buttonText!),
              ),
            ],
          ),
        );
      }
    );
  }
}
