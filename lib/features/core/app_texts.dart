import 'package:flutter/material.dart';

class AppTexts {
  static Text semibold({required String text, Color? color, double? fontSize}) {
    return Text(
      text,
      style: TextStyle(
        fontWeight: FontWeight.w600,
        color: color ?? Colors.white,
        fontSize: fontSize ?? 18.0
      ),
    );
  }

  static Text medium({required String text, Color? color, double? fontSize, TextAlign? align}) {
    return Text(
      text,
      style: TextStyle(
        fontWeight: FontWeight.w500,
        color: color ?? Colors.white,
        fontSize: fontSize ?? 14.0
      ),
      textAlign: align ?? TextAlign.start,
    );
  }
}