import 'package:flutter/material.dart';

class CustomShapeCliper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final h = size.height;
    final w = size.width;
    final path = Path();

    // Point 1 (0, 0)
    path.lineTo(0, h);
    // Point 2 (0, h-30)
    // Point 3 (30, h-30)
    path.quadraticBezierTo(0, h - 30, 30, h - 30);
    // Point 4 (w/2, h-50)
    // path.quadraticBezierTo(30, h - 30, w / 2 - 20, h - 43);
    // path.quadraticBezierTo(w / 2 - 20, h - 43, w / 2 + 20, h - 43);
    // path.quadraticBezierTo(w / 2 + 20, h - 43, w - 30, h - 30);

    path.quadraticBezierTo(w / 2, h - 55, w - 30, h - 30);
    path.quadraticBezierTo(w, h - 30, w, h);
    path.lineTo(w, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return true;
  }
}
