import 'package:flutter/material.dart';

class RichTextWidget extends StatelessWidget {
  final Color? color;
  final IconData? icon;
  final String? text;
  final String? boldText;

  const RichTextWidget({
    super.key,
    this.color = Colors.black,
    this.icon,
    this.text,
    this.boldText,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: TextStyle(color: color, fontSize: 11.0),
        children: [
          if (icon != null)
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: Icon(icon!, color: color, size: 11.0),
          ),
          if (text != null)
          TextSpan(text: text),
          if (boldText != null)
          TextSpan(
            text: boldText,
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
