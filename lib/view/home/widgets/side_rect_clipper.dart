import 'package:flutter/material.dart';

class SideRectClipper extends CustomClipper<Rect> {
  final double cut;
  SideRectClipper(this.cut);

  @override
  Rect getClip(Size size) {
    return Rect.fromLTWH(cut, 0, size.width - cut * 2, size.height);
  }

  @override
  bool shouldReclip(covariant CustomClipper<Rect> oldClipper) => false;
}
