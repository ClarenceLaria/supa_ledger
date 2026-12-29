import 'package:flutter/material.dart';

class TextFieldWidget extends StatefulWidget {
  final String? labelText;
  final String hintText;
  final Icon? icon;
  final TextAlign align;
  final Color color;
  final bool expandToParentHeight;
  final double? fieldHeight;
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;

  const TextFieldWidget({
    super.key,
    this.labelText,
    required this.hintText,
    this.icon,
    this.align = TextAlign.start,
    this.color = Colors.white,
    this.expandToParentHeight = false,
    this.fieldHeight,
    this.onChanged,
    this.controller,
  });

  @override
  State<TextFieldWidget> createState() => _TextFieldWidgetState();
}

class _TextFieldWidgetState extends State<TextFieldWidget> {
  late TextEditingController _internalController;

  TextEditingController get _effectiveController => widget.controller ?? _internalController;

  @override
  void initState() {
    super.initState();
    _internalController = TextEditingController();
  }

  @override
  void dispose() {
    _internalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final textField = SizedBox(
      height: widget.fieldHeight,
      child: 
      TextField(
        onChanged: widget.onChanged,
        controller: _effectiveController,
        textAlign: widget.align,
        textAlignVertical: TextAlignVertical.center,
        decoration: InputDecoration(
          hintText: widget.hintText,
          prefixIcon: widget.icon,
          prefixIconColor: Colors.grey,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 8,
          ),
          isDense: true,
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey.shade700, width: 0.5,),
            borderRadius: BorderRadius.circular(2),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey.shade700, width: 0.5,),
            borderRadius: BorderRadius.circular(2),
          ),
          filled: true,
          fillColor: widget.color,
        ),
        ),
    );

    // App-bar usage: no label, so return only the TextField.
    if (widget.labelText == null) {
      return textField;
    }

    // Form usage: show the label above the TextField.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.labelText != null) ...[
          Text(
            widget.labelText!,
            style: theme.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w500,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8), // Reduced from 8
        ],
        textField,
      ],
    );
  }
}
