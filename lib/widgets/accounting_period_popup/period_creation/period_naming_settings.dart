
import 'package:flutter/material.dart';
import 'package:supa_ledger/widgets/accounting_period_popup/period_creation/fiscal_year_details.dart';
import 'package:supa_ledger/widgets/text_field_widget.dart';

class PeriodNamingSettings extends StatelessWidget {
  final TextEditingController controller;
  final bool autoOpen;
  final ValueChanged<bool> onAutoOpenChanged;
  final ValueChanged<String> onCodePrefixChange;

  const PeriodNamingSettings({
    super.key,
    required this.controller,
    required this.autoOpen,
    required this.onAutoOpenChanged,
    required this.onCodePrefixChange,
  });

  @override
  Widget build(BuildContext context) {
    return PeriodFormPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const PeriodFormLabel('NAMING PATTERN & CODE PREFIX'),
          Row(
            children: [
              Expanded(
                child: TextFieldWidget(
                  hintText: 'FY2025-M',
                  controller: controller,
                  onChanged: (value) => onCodePrefixChange(value),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  controlAffinity: ListTileControlAffinity.leading,
                  value: autoOpen,
                  onChanged: (value) =>
                      onAutoOpenChanged(value ?? false),
                  title: const Text(
                    'Auto-open 1st period',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
