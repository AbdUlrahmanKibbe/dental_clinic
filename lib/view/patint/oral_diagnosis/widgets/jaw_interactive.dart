import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'tooth_widget.dart';

class JawInteractive extends StatelessWidget {
  final bool isUpper;
  const JawInteractive({required this.isUpper, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const double width = 300;
    const double height = 190;
    const double radius = 122.0;
    const int count = 14;
    const Size normalSize = Size(30, 30);
    const Size largeSize = Size(40, 40); // مثلا 50×50 للسنان الكبيرة

    // مقدار الدفع عمودياً
    const double verticalPush = 66.0;

    // مركز القوس
    final Offset center = Offset(
      width / 2,
      height / 2 + (isUpper ? verticalPush : -verticalPush),
    );

    // نحدد أي أسنان تكبّر
    final largeIds =
        isUpper
            ? {1, 2, 3, 4, 11, 12, 13, 14}
            : {15, 16, 17, 18, 25, 26, 27, 28};

    // نبني إعدادات كل سن
    final teethConfig = List.generate(count, (i) {
      final int id = isUpper ? i + 1 : i + 15;
      // زاوية الهيكل كما كان
      final double t = i / (count - 1);
      final double angle = lerpDouble(0, pi, t)!;
      final double dySign = isUpper ? -1.2 : 1.2;

      // موقع السن في القوس
      final Offset pos =
          center + Offset(cos(angle) * radius, sin(angle) * radius * dySign);

      // اختر الحجم بناءً على الـ ID
      final Size size = largeIds.contains(id) ? largeSize : normalSize;

      // احسب الإزاحة بناءً على حجم السن
      final double left = pos.dx - size.width / 2;
      final double top = pos.dy - size.height / 2;

      return {'id': id, 'left': left, 'top': top, 'size': size};
    });

    return Center(
      child: SizedBox(
        width: width,
        height: height,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // الخلفية
            Positioned.fill(
              child: SvgPicture.asset(
                isUpper
                    ? 'assets/jaws/upper_jaw.svg'
                    : 'assets/jaws/lower_jaw.svg',
                fit: BoxFit.contain,
              ),
            ),
            // الأسنان
            for (var cfg in teethConfig)
              ToothWidget(
                id: cfg['id'] as int,
                isUpper: isUpper,
                left: cfg['left'] as double,
                top: cfg['top'] as double,
                size: cfg['size'] as Size,
              ),
          ],
        ),
      ),
    );
  }
}
