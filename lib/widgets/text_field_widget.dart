import 'package:flutter/material.dart';

class TextFieldWidget extends StatefulWidget {
  final String? labelText;
  final String hintText;
  final Icon? icon;
  final TextAlign align;
  final Color color;
  final bool expandToParentHeight;

  const TextFieldWidget({
    super.key,
    this.labelText,
    required this.hintText,
    this.icon,
    this.align = TextAlign.center,
    this.color = Colors.white,
    this.expandToParentHeight = false,
  });

  @override
  State<TextFieldWidget> createState() => _TextFieldWidgetState();
}

class _TextFieldWidgetState extends State<TextFieldWidget> {
  final TextEditingController _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final textField = TextField(
      controller: _textController,
      textAlign: widget.align,
      expands: widget.expandToParentHeight,
      minLines: widget.expandToParentHeight ? null : 1,
      maxLines: widget.expandToParentHeight ? null : 1,
      textAlignVertical: TextAlignVertical.center,
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: theme.textTheme.bodyMedium?.copyWith(
          color: Colors.grey,
          fontSize: 12,
        ),
        prefixIcon: widget.icon,
        prefixIconColor: Colors.grey,
        prefixIconConstraints: const BoxConstraints(minWidth: 32, minHeight: 0),
        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(2),
          borderSide: const BorderSide(color: Colors.grey, width: 0.5),
        ),
        isDense: true,
        filled: true,
        fillColor: widget.color,
      ),
    );

    // App-bar usage: no label, so return only the TextField.
    if (widget.labelText == null) {
      return textField;
    }

    // Form usage: show the label above the TextField.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          widget.labelText!,
          style: theme.textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        textField,
      ],
    );
  }
}
