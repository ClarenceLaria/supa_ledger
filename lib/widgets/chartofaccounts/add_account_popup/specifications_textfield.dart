import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SpecificationsTextfield extends StatefulWidget {
  final String? labelText;
  final String hintText;
  final Widget? suffix;
  final Widget? prefix;
  final Icon? icon;
  final Color color;
  final bool isRequired;
  final double? fieldHeight;
  final bool readOnly;
  final ValueChanged<String>? onChange;
  final TextInputType keyboard;
  final List<TextInputFormatter>? formatters;

  const SpecificationsTextfield({
    super.key,
    this.labelText,
    required this.hintText,
    this.suffix,
    this.prefix,
    this.icon,
    this.color = Colors.white,
    this.isRequired = false,
    this.fieldHeight,
    this.readOnly = false,
    this.onChange,
    this.keyboard = TextInputType.text,
    this.formatters,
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
    final textField = SizedBox(
      height: widget.fieldHeight,
      child: TextField(
        onChanged: widget.onChange,
        keyboardType: widget.keyboard,
        readOnly: widget.readOnly,
        enableInteractiveSelection: !widget.readOnly,
        controller: _textController,
        textAlign: TextAlign.start,
        textAlignVertical: TextAlignVertical.center,
        inputFormatters: widget.formatters ?? [FilteringTextInputFormatter.allow(RegExp(r'.*')),],
        decoration: InputDecoration(
          hintText: widget.hintText,
          prefixIcon: widget.prefix,
          prefixIconConstraints: BoxConstraints(maxHeight: 40, maxWidth: 50),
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
              if (widget.icon != null) ...[
                WidgetSpan(
                  child: widget.icon!,
                  style: TextStyle(color: Colors.grey),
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
