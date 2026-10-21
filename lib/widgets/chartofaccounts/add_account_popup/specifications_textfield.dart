import 'package:flutter/material.dart';

class SpecificationsTextfield extends StatefulWidget {
  final String? labelText;
  final String hintText;
  final Widget? suffix;
  final Icon? icon;
  final Color color;
  final bool isRequired;
  final double? fieldHeight;

  const SpecificationsTextfield({
    super.key,
    this.labelText,
    required this.hintText,
    this.suffix,
    this.icon,
    this.color = Colors.white,
    this.isRequired = false,
    this.fieldHeight,
  });

  @override
  State<SpecificationsTextfield> createState() =>
      _SpecificationsTextfieldState();
}

class _SpecificationsTextfieldState extends State<SpecificationsTextfield> {
  final TextEditingController _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final textField = SizedBox(
      height: widget.fieldHeight,
      child: TextField(
        controller: _textController,
        textAlign: TextAlign.start,
        textAlignVertical: TextAlignVertical.center,
        decoration: InputDecoration(
          hintText: widget.hintText,
          suffixIcon: widget.suffix,
          suffixIconConstraints: BoxConstraints(maxHeight: 32),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 8,
          ),
          isDense: true,
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey.shade700, width: 0.5),
            borderRadius: BorderRadius.circular(2),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey.shade700, width: 0.5),
            borderRadius: BorderRadius.circular(2),
          ),
          filled: true,
          fillColor: widget.color,
        ),
      ),
    );

    // Form usage: show the label above the TextField.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            style: TextStyle(color: Colors.black, fontSize: 11.0),
            children: [
              TextSpan(text: "${widget.labelText}"),
              if (widget.isRequired) ...[
                TextSpan(
                  text: "*",
                  style: TextStyle(color: Colors.red),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 8), // Reduced from 8
        textField,
      ],
    );
  }
}
