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
      onPressed: () {},
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon),
          SizedBox(width: 10),
          Text(btnText),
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
      onPressed: () {},
      child: Row(
        children: [
          Icon(icon),
          SizedBox(width: 10),
          Text(btnText),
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
      onPressed: () {},
      child: Row(
        children: [
          Icon(icon),
          SizedBox(width: 10),
          Text(btnText),
        ],
      ),
    );
  }
}
