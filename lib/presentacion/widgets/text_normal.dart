import 'package:flutter/material.dart';

Widget titleNormal(String text, {Color textColor = Colors.black}) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(
          fontSize: 16, fontWeight: FontWeight.w400, color: textColor),
    ),
  );
}
