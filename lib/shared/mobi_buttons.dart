import 'package:flutter/material.dart';

class MobiButtons {
  static Widget iconButton({required Function onPressed, required Widget icon, BoxShape? shape, BorderRadius? radius}) {
    return GestureDetector(
      onTap: () => onPressed(),
      child: Container(
        padding: const EdgeInsets.all(10.0),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: radius ?? BorderRadius.circular(100),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xEE2F353A),
              Color(0xEE1C1F22)
            ]
          ),
          boxShadow: [
            BoxShadow(
              color: Color(0xEE1F2427),
              offset: Offset(5, 5),
              blurRadius: 16.0
            ),
            BoxShadow(
              color: Color(0xEE485057),
              offset: Offset(-5, -5),
              blurRadius: 16.0
            )
          ],
          border: Border.all(
            color: Color(0xEE2C3036),
            width: 2.0
          )
        ),
        child: icon,
      ),
    );
  }

  static Widget iconButtonColored({required Function onPressed, required Widget icon, BoxShape? shape, BorderRadius? radius, EdgeInsets? padding}) {
    return GestureDetector(
      onTap: () => onPressed(),
      child: Container(
        padding: padding ?? EdgeInsets.all(10.0),
        decoration: BoxDecoration(
          borderRadius: radius ?? BorderRadius.circular(100),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xEE11A8FD),
              Color(0xEE0081C9)
            ]
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .5),
              offset: Offset(5, 5),
              blurRadius: 16.0
            ),
            BoxShadow(
              color: Color(0xEE262E32),
              offset: Offset(-5, -5),
              blurRadius: 16.0
            )
          ],
          border: Border.all(
            color: Color(0xEE058DD9),
            width: 2.0
          )
        ),
        child: icon,
      ),
    );
  }

  static Widget flatIconButton({required Function onPressed, required Widget icon}) {
    return
      IconButton(
        onPressed: () => onPressed(),
        icon: icon
      );
  }
}