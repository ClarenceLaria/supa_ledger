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

    return Container(
      color: Colors.white,
      height: 30,
      child: DropdownMenu <String>(
        enableSearch: true,
        enableFilter: true,
        hintText: "Select account",
        expandedInsets: EdgeInsets.zero,
        initialSelection: selectedValue,
        textStyle: const TextStyle(
          fontSize: 13,
          height: 1.0,
        ),
        width: 300,
        trailingIcon: const Icon(
          Icons.arrow_drop_down,
          size: 20,
        ),
        selectedTrailingIcon: const Icon(
          Icons.arrow_drop_up,
          size: 20,
        ),
        inputDecorationTheme: InputDecorationTheme(
          isDense: true,
          filled: true,
          fillColor: Colors.white,
          constraints: BoxConstraints(
            minHeight: 30,
            maxHeight: 30,
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 0,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(2)),
            borderSide: BorderSide(
              color: Colors.grey.shade700,
              width: 0.5,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(2)),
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