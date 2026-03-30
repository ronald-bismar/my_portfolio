import 'package:flutter/material.dart';

class ElevatedButtonRounded extends StatelessWidget {
  final String textButton;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color textColor;
  const ElevatedButtonRounded(
      {super.key,
      this.textButton = "???",
      required this.onPressed,
      this.backgroundColor = Colors.blue,
      this.textColor = Colors.white});
  @override
  Widget build(
    BuildContext context,
  ) {
    return ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(textButton));
  }
}
