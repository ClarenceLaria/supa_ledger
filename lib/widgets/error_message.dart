import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:supa_ledger/widgets/buttons.dart';

class ErrorMessage extends StatelessWidget {
  const ErrorMessage({super.key, required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(message),
        const SizedBox(height: 8),
        CustomOutlinedButton(
          onPressed: onRetry,
          btnText: "Retry",
          icon: Icons.refresh_outlined,
        ),
      ],
    );
  }
}
