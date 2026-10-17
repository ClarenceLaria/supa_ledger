import 'package:flutter/material.dart';

class TextFieldWidget extends StatefulWidget {
  final String? labelText;
  final String hintText;
  final Icon? icon;
  final TextAlign align;
  final Color color;

  const TextFieldWidget({
    super.key,
    this.labelText,
    required this.hintText,
    this.icon,
    this.align = TextAlign.center, 
    this.color = Colors.white,
  });

  @override
  State<TextFieldWidget> createState() => _TextFieldWidgetState();
}

class _TextFieldWidgetState extends State<TextFieldWidget> {
  final TextEditingController _textController = TextEditingController();

  @override
  void dispose () {
    _textController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _textController,
      textAlign: widget.align,
      textAlignVertical: TextAlignVertical.center,
      decoration: InputDecoration(
        labelText: widget.labelText,
        hintText: widget.hintText,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(2), borderSide: BorderSide(color: Colors.grey, width: 0.5)),
        prefixIcon: Padding(padding: EdgeInsets.only(right: 4), child:widget.icon),
        prefixIconColor: Colors.grey,
        hintStyle: TextStyle(fontSize: Theme.of(context).textTheme.bodyMedium?.fontSize, color: Colors.grey),
        contentPadding: EdgeInsets.symmetric(horizontal: 8.0),
        prefixIconConstraints: BoxConstraints(
          minHeight: 0,
          minWidth: 32
        ),
        filled: true,
        fillColor: widget.color,
      ),
    );
  }
}