import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

void toast(BuildContext context, {bool isError = false, text = ''}) {
  toastification.show(
    context: context,
    title: Text(text),
    autoCloseDuration: const Duration(seconds: 3),
    backgroundColor: isError ? Colors.red : Colors.green,
    foregroundColor: Colors.white,
    borderRadius: BorderRadius.circular(2),
    borderSide: BorderSide(color: isError ? Colors.red : Colors.green),
    icon: isError ? Icon(Icons.warning_amber_outlined, color: Colors.yellow) : Icon(Icons.check_circle, color: Colors.white,),
    type: isError ? ToastificationType.error : ToastificationType.success,
  );
}
