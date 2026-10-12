import 'package:flutter/material.dart';

class CustomOutlinedButton extends StatelessWidget {
  final String btnText;
  final IconData? icon;
  final VoidCallback? onPressed;

  const CustomOutlinedButton({
    super.key,
    required this.btnText,
    this.icon,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed ?? () {},
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (icon != null) ...[Icon(icon), const SizedBox(width: 10)],
          Flexible(
            child: Text(btnText, softWrap: true, textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }
}

class CustomElevatedButton extends StatelessWidget {
  final String btnText;
  final IconData? icon;
  final VoidCallback? onPressed;

  const CustomElevatedButton({
    super.key,
    required this.btnText,
    this.icon,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed ?? () {},
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[Icon(icon), const SizedBox(width: 10)],
          Flexible(
            child: Text(btnText, softWrap: true, textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }
}

class CustomFilledButton extends StatelessWidget {
  final String btnText;
  final IconData? icon;
  final VoidCallback? onPressed;

  const CustomFilledButton({
    super.key,
    required this.btnText,
    this.icon,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed ?? () {},
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[Icon(icon), const SizedBox(width: 10)],
          Flexible(
            child: Text(btnText, softWrap: true, textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }
}

class CustomIconButton extends StatelessWidget {
  final IconData icon;
  final String toolTipText;
  final VoidCallback? onPressed;

  const CustomIconButton({
    super.key,
    required this.icon,
    required this.toolTipText,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: toolTipText,
      onPressed: onPressed ?? () {},
      icon: Icon(icon),
    );
  }
}
