import 'package:flutter/material.dart';

class CustomBadge extends StatelessWidget {
  final Color color;
  final Widget childWidget;

  const CustomBadge({
    super.key,
    required this.color,
    required this.childWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(2),
      ),
      child: Center(child: childWidget),
    );
  }
}
