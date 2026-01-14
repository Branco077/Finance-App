import 'package:flutter/material.dart';

class WaveClipperFront extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    final cut = size.height - 18;

    path.lineTo(0, cut);

    path.quadraticBezierTo(
      size.width * 0.25,
      cut - 50,
      size.width * 0.55,
      cut,
    );

    path.quadraticBezierTo(
      size.width * 0.85,
      cut + 45,
      size.width,
      cut - 8,
    );

    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class WaveClipperBack extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    final cut = size.height - 30;

    path.lineTo(0, cut);

    path.quadraticBezierTo(
      size.width * 0.22,
      cut - 64,
      size.width * 0.58,
      cut,
    );

    path.quadraticBezierTo(
      size.width * 0.92,
      cut + 55,
      size.width,
      cut - 12,
    );

    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
