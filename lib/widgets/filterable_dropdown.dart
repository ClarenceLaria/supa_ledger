import 'package:flutter/material.dart';
import 'package:supa_ledger/models/account_type.dart';

class FilterableDropdown extends StatelessWidget {
  final String? selectedValue;
  final List<AccountModel> data;
  final ValueChanged<String?> onSelected;

  const FilterableDropdown({
    super.key,
    this.selectedValue,
    required this.onSelected,
    required this.data,
  });


  @override
  Widget build(BuildContext context) {
    final entries = data.map<DropdownMenuEntry<String>>(
      (AccountModel account) {
        final label =
            '${account.code} - ${account.name} (${account.subcategory})';

        return DropdownMenuEntry<String>(
          value: label,
          label: label,
        );
      },
    ).toList();

    return DropdownMenu <String>(
      enableSearch: true,
      enableFilter: true,
      label: const Text("Select account"),
      expandedInsets: EdgeInsets.zero,
      initialSelection: selectedValue,
      width: 300,
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        contentPadding: EdgeInsets.symmetric(vertical: 5)
      ),
      onSelected: onSelected,
      dropdownMenuEntries: entries,
    );
  }
}