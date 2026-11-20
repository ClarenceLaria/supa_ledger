import 'package:flutter/material.dart';
import 'package:supa_ledger/features/mpesa_statement/presentation/models/mpesa_review_item.dart';

class ClassificationDropdown extends StatefulWidget {
  final Map<String, String> classifications;
  final Map<String, String> classificationAccounts;
  final MpesaReviewItem transaction;

  const ClassificationDropdown({
    super.key, 
    required this.classifications,
    required this.classificationAccounts,
    required this.transaction,
  });

  @override
  State<ClassificationDropdown> createState() => _ClassificationDropdownState();
}

class _ClassificationDropdownState extends State<ClassificationDropdown> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DropdownButtonFormField<String>(
          initialValue: widget.classifications[widget.transaction.id],
          isExpanded: true,
          decoration: InputDecoration(
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 8,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          hint: const Text(
            'Select classification',
            style: TextStyle(fontSize: 11),
          ),
          items: widget.classificationAccounts.keys.map((account) {
            return DropdownMenuItem(
              value: account,
              child: Text(
                account,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11),
              ),
            );
          }).toList(),
          onChanged: (value) {
            setState(() {
              if (value == null || value == 'Unclassified') {
                widget.classifications.remove(widget.transaction.id);
              } else {
                widget.classifications[widget.transaction.id] = value;
              }
            });
          },
        ),
      ],
    );
  }
}