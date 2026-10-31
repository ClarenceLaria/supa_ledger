import 'package:flutter/material.dart';

void showSnackBar(BuildContext context,
    {bool isError = false, String text = ""}) {
  ScaffoldMessenger.of(context).hideCurrentSnackBar();
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(text),
      behavior: SnackBarBehavior.floating,
      backgroundColor: isError ? Colors.red : Colors.green,
    ),
  );
}
