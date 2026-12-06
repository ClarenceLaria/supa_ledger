
import 'package:flutter/material.dart';

class GraceWindowField extends StatefulWidget {
  const GraceWindowField({super.key});

  @override
  State<GraceWindowField> createState() => _GraceWindowFieldState();
}

class _GraceWindowFieldState extends State<GraceWindowField> {
  final TextEditingController _controller =
      TextEditingController(text: '5');

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'GRACE WINDOW (POST-MONTH END)',
          style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w500,),
        ),

        const SizedBox(height: 8),

        Row(
          children: [
            SizedBox(
              width: 125,
              child: TextField(
                controller: _controller,
                textAlign: TextAlign.center,
                textAlignVertical: TextAlignVertical.center,
                decoration: InputDecoration(
                  hintText: "5",
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 8,
                  ),
                  isDense: true,
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey.shade700, width: 0.5,),
                    borderRadius: BorderRadius.circular(2),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey.shade700, width: 0.5,),
                    borderRadius: BorderRadius.circular(2),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
        ),
            ),

            const SizedBox(width: 8),

            const Text(
              'Days (KRA prep buffer)',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: Colors.grey),
            ),
          ],
        ),

        const SizedBox(height: 6),

        const Text(
          'Auto-locks to Admin-only after 5th Jan',
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: Colors.grey),
        ),
      ],
    );
  }
}
