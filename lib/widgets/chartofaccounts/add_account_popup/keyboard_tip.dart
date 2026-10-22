import 'package:flutter/material.dart';

class KeyboardTip extends StatelessWidget {
  const KeyboardTip({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(2),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.keyboard_outlined, color: Colors.grey, size: 18),
          SizedBox(width: 12),
          Expanded(
            child: Text.rich(
              TextSpan(
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF606672),
                  height: 1.4,
                ),
                children: [
                  TextSpan(text: 'Tip: Use '),
                  TextSpan(
                    text: 'Tab',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  TextSpan(text: ' to move between inputs and '),
                  TextSpan(
                    text: 'Ctrl + Enter',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  TextSpan(text: ' to save quickly.'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
