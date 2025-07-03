import 'package:flutter/material.dart';

class IconWithHandle extends StatelessWidget {
  final double barWidth;
  final double barHeight;
  final Color barColor;
  final double spacing;

  const IconWithHandle({
    this.barWidth = 60,
    this.barHeight = 6,
    this.barColor = const Color(0xFFABB4BD),
    this.spacing = 2,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: barWidth,
          height: barHeight,
          decoration: ShapeDecoration(
            color: barColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(barHeight / 2),
            ),
          ),
        ),
        SizedBox(height: spacing),
      ],
    );
  }
}
