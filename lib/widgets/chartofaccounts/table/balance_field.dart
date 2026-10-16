import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class BalanceField extends StatefulWidget {
  final double initialValue;

  const BalanceField({super.key, required this.initialValue});

  @override
  State<BalanceField> createState() => _BalanceFieldState();
}

class _BalanceFieldState extends State<BalanceField> {
  late final TextEditingController controller;

  @override
  void initState() {
    super.initState();
    final formatedInitialValue = NumberFormat('#,##0.00').format(widget.initialValue);
    controller = TextEditingController(text: formatedInitialValue);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38,
      child: Row(
        children: [
          Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: Color(0xFFF9FAFB),
              border: Border.fromBorderSide(BorderSide(color: Colors.grey)),
            ),
            child: Text('KES', style: TextStyle(fontSize: 13)),
          ),
          Expanded(
            child: TextField(
              controller: controller,
              textAlign: TextAlign.right,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              decoration: const InputDecoration(
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 9,
                ),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.zero),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.zero,
                  borderSide: BorderSide(color: Color(0xFF667085)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.zero,
                  borderSide: BorderSide(color: Color(0xFF344054), width: 1.5),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
