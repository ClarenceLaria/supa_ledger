import 'package:flutter/material.dart';
import 'package:supa_ledger/models/account_type.dart';

class FilterableDropdown extends StatelessWidget {
  final String selectedValue;
  final List<AccountModel> data;
  final ValueChanged<String?> onSelected;

  const FilterableDropdown({
    super.key,
    required this.selectedValue,
    required this.onSelected,
    required this.data,
  });


  @override
  Widget build(BuildContext context) {
    return DropdownMenu <String>(
      enableSearch: true,
      enableFilter: true,
      label: const Text("Select account"),
      width: 300,
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        contentPadding: EdgeInsets.symmetric(vertical: 5)
      ),
      onSelected: onSelected,
      dropdownMenuEntries: data.map<DropdownMenuEntry<String>>((AccountModel value) {
        return DropdownMenuEntry<String>(
          value: "${value.code} - ${value.name} (${value.subcategory})", 
          label: "${value.code} - ${value.name} (${value.subcategory})",
        );
      }).toList(),
    );
  }
}