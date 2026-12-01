import 'package:flutter/material.dart';

class IconContainer extends StatelessWidget {
  final Color iconColor;
  final Color bgColor;
  final Color borderColor;
  final IconData icon;

  const IconContainer({
    super.key,
    required this.iconColor,
    required this.bgColor,
    required this.borderColor,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      width: 38,
      decoration: BoxDecoration(
        color: bgColor,
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Icon(
        icon,
        color: iconColor,
        size: 20,
      ),
    );
  }
}