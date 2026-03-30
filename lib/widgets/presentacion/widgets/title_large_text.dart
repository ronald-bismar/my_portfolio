import 'package:flutter/material.dart';

titleText(String text, {Color textColor = Colors.black}) {
  return FittedBox(
      fit: BoxFit.contain,
      child: Text(
        text,
        style: TextStyle(
            fontSize: 50, fontWeight: FontWeight.bold, color: textColor),
      ));
}
