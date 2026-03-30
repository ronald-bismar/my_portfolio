import 'package:flutter/material.dart';

titleMedium(String text, {Color textColor = Colors.black}) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(
          fontSize: 20, fontWeight: FontWeight.w400, color: textColor),
    ),
  );
}
