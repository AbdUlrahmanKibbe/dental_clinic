import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'tooth_widget.dart';

class JawInteractive extends StatelessWidget {
  final bool isUpper;
  final bool editable;           

  const JawInteractive({
    Key? key,
    required this.isUpper,
    this.editable = false,        // ← افتراضي للمشاهدة فقط
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const double width = 300, height = 190, radius = 122.0;
    const int count = 14;
    const Size normalSize = Size(30, 30), largeSize = Size(40, 40);
    const double verticalPush = 66.0;

    final center = Offset(width/2, height/2 + (isUpper ? verticalPush : -verticalPush));
    final largeIds = isUpper
      ? {1,2,3,4,11,12,13,14}
      : {15,16,17,18,25,26,27,28};

    final teethConfig = List.generate(count, (i) {
      final id = isUpper ? i+1 : i+15;
      final t = i/(count-1), angle = lerpDouble(0, pi, t)!;
      final dySign = isUpper ? -1.2 : 1.2;
      final pos = center + Offset(cos(angle)*radius, sin(angle)*radius*dySign);
      final size = largeIds.contains(id) ? largeSize : normalSize;
      return {
        'id': id,
        'left': pos.dx - size.width/2,
        'top':  pos.dy - size.height/2,
        'size': size
      };
    });

    return Center(
      child: SizedBox(
        width: width, height: height,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: SvgPicture.asset(
                isUpper ? 'assets/jaws/upper_jaw.svg' : 'assets/jaws/lower_jaw.svg',
                fit: BoxFit.contain,
              ),
            ),
            for (var cfg in teethConfig)
              ToothWidget(
                id:       cfg['id']  as int,
                isUpper:  isUpper,
                left:     cfg['left']  as double,
                top:      cfg['top']   as double,
                size:     cfg['size']  as Size,
                editable: editable,         // ← نمرّر هذه القيمة
              ),
          ],
        ),
      ),
    );
  }
}
