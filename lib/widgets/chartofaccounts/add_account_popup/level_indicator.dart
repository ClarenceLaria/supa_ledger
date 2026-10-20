import 'package:flutter/material.dart';

class LevelIndicatorWidget extends StatelessWidget {
  const LevelIndicatorWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(
              4,
            ), // Spaces the circle border away from the text
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color:
                    theme.colorScheme.secondary, // Color of the circle border
                width: 2.0, // Thickness of the border
              ),
            ),
            child: const Text('1', style: TextStyle(fontSize: 11)),
          ),
          Text('Category (Level 1)', style: TextStyle(fontSize: 11)),
        ],
      ),
    );
  }
}
