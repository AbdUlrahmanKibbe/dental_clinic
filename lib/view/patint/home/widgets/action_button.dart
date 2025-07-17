import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class ActionButton extends StatelessWidget {
  const ActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 54.39,
      height: 26.01,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(3),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 3),
      child: CustomPaint(
        painter: _WaveformPainter(),
      ),
    );
  }
}

class _WaveformPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 1;

    final List<double> heights = [
      2, 2, 2, 4, 6, 10, 7, 12, 6, 3, 6, 4, 2, 1, 6, 9, 7, 12, 7, 4, 2, 2, 2,
    ];

    final double spacing = size.width / heights.length;

    for (int i = 0; i < heights.length; i++) {
      final x = i * spacing;
      final y = (size.height - heights[i]) / 2; // وسط الارتفاع
      canvas.drawLine(Offset(x, y), Offset(x, y + heights[i]), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
