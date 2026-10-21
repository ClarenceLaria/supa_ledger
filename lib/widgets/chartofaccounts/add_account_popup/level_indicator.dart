import 'package:flutter/material.dart';

class LevelIndicatorWidget extends StatelessWidget {
  final String level;
  final String levelTitle;

  const LevelIndicatorWidget({
    super.key,
    required this.level,
    required this.levelTitle,
  });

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
            child: Text(level, style: TextStyle(fontSize: 11)),
          ),
          const SizedBox(width: 5,),
          Text('$levelTitle (Level $level)', style: TextStyle(fontSize: 11)),
        ],
      ),
    );
  }
}
