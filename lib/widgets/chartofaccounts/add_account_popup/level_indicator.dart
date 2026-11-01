import 'package:flutter/material.dart';

class LevelIndicatorWidget extends StatelessWidget {
  final String level;
  final String levelTitle;
  final bool isComplete;

  const LevelIndicatorWidget({
    super.key,
    required this.level,
    required this.levelTitle,
    required this.isComplete,
  });

  @override
  Widget build(BuildContext context) {
    final color = isComplete ? Theme.of(context).colorScheme.secondary : Colors.black;

    return SizedBox(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: color, 
                width: 2.0,
              ),
            ),
            child: Text(level, style: TextStyle(fontSize: 11, color: color)),
          ),
          const SizedBox(width: 5,),
          Text('$levelTitle (Level $level)', style: TextStyle(fontSize: 11, color: color),),
        ],
      ),
    );
  }
}
