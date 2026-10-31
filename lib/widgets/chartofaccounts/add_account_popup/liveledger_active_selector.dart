import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supa_ledger/features/accounts/presentation/charts_of_accounts/add_account_form.dart';

class LiveledgerActiveSelector extends StatelessWidget {
  const LiveledgerActiveSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AddAccountFormProvider>(
      builder: (context, provider, child) {
        return Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Account Status',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                  ),
                  Text(
                    provider.isActive
                        ? 'Include in active journals'
                        : 'Excluded from active journals',
                    style: const TextStyle(fontSize: 12, color: Color(0xFF606672)),
                  ),
                ],
              ),
            ),
            Switch(
              value: provider.isActive,
              activeTrackColor: const Color(0xFF007A50),
              activeThumbColor: Colors.white,
              onChanged: (value) {
                provider.setIsActive(value);
              },
            ),
          ],
        );
      }
    );
  }
}
