import 'package:flutter/material.dart';

class BooleanDropdown extends StatefulWidget {
  final String? labelText;

  const BooleanDropdown({
    super.key,
    this.labelText,
  });

  @override
  State<BooleanDropdown> createState() => _BooleanDropdownState();
}

class _BooleanDropdownState extends State<BooleanDropdown> {
  // Use bool? if you want to start with a hint, or bool (e.g., = true) for a default
  bool? _selectedValue;

  final Map<bool, String> statusOptions = {
    true: 'Yes',
    false: 'No',
  };

  @override
  Widget build(BuildContext context) {
    final entries = statusOptions.entries.map((entry) {return DropdownMenuEntry<bool>(value: entry.key, label: entry.value);});
    final theme = Theme.of(context);

    final dropDown =  DropdownMenu<bool>(
      hintText: 'Select account',
      expandedInsets: EdgeInsets.zero,
      initialSelection: _selectedValue,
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
      onSelected: (bool? val){
        setState(() {
          _selectedValue = val;
        });
      },
      dropdownMenuEntries: entries.toList(),
    );

    if (widget.labelText == null) {
      return dropDown;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.labelText != null) ...[
          Text(
            widget.labelText!.toUpperCase(),
            style: theme.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w500,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8), // Reduced from 8
        ],
        SizedBox(height: 32,child: dropDown),
      ],
    );
  }
}
