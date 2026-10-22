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

    return SizedBox(
      height: 30,
      width: 300,
      child: DropdownMenu<String>(
        enableSearch: true,
        enableFilter: true,
        hintText: 'Select account',
        expandedInsets: EdgeInsets.zero,
        initialSelection: selectedValue,
        width: 300,
        textStyle: const TextStyle(
          fontSize: 13,
          height: 1.0,
        ),
        trailingIcon: const SizedBox(
          width: 24,
          height: 40,
          child: Center(
            child: Icon(
              Icons.arrow_drop_down,
              size: 18,
            ),
          ),
        ),
        selectedTrailingIcon: const SizedBox(
          width: 24,
          height: 40,
          child: Center(
            child: Icon(
              Icons.arrow_drop_up,
              size: 18,
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          isDense: true,
          filled: true,
          fillColor: Colors.white,
          constraints: const BoxConstraints.tightFor(
            height: 40,
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 0,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(2),
            borderSide: BorderSide(
              color: Colors.grey.shade700,
              width: 0.5,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(2),
            borderSide: BorderSide(
              color: Colors.grey.shade700,
              width: 0.5,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(2),
            borderSide: BorderSide(
              color: Colors.grey.shade700,
              width: 0.5,
            ),
          ),
        ),
        onSelected: onSelected,
        dropdownMenuEntries: entries,
      ),
    );
  }
}