import 'package:flutter/material.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';

class MessageBubble extends StatelessWidget {
  final String text;
  final bool isMe; 
  final DateTime time;
  final String imagePath; 

  const MessageBubble({
    super.key,
    required this.text,
    required this.isMe,
    required this.time,
    required this.imagePath,
  });

  String _formatTime(DateTime t) {
    final h = t.hour.toString().padLeft(2, '0');
    final m = t.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  @override
  Widget build(BuildContext context) {
    final formatted = _formatTime(time);

    if (!isMe) {
      return Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        width: MediaQuery.of(context).size.width,
        height: 97,
        child: Stack(
          children: [
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                width: 265,
                height: 73,
                decoration: const ShapeDecoration(
                  color: AppColors.patientMessageBg,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              right: 20,
              top: 17,
              child: SizedBox(
                width: 215,
                child: Text(
                  text,
                  style: const TextStyle(
                    color: AppColors.textA6A3B8,
                    fontSize: 16,
                    fontFamily: 'Nunito',
                    height: 1.2,
                    letterSpacing: -0.24,
                  ),
                ),
              ),
            ),
            // توقيت المريض
            Positioned(
              right: 9,
              top: 77,
              child: Text(
                formatted,
                style: const TextStyle(
                  color: AppColors.textA6A3B8,
                  fontSize: 13,
                  fontFamily: 'Nunito',
                  height: 1.2,
                  letterSpacing: -0.24,
                ),
              ),
            ),
          ],
        ),
      );
    } else {
      return Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        width: MediaQuery.of(context).size.width,
        height: 97,
        child: Stack(
          children: [
            // صورة الطبيب على اليسار
            Positioned(
              left: 0,
              top: 36,
              child: CircleAvatar(
                backgroundImage: AssetImage(imagePath),
                radius: 19,
              ),
            ),
            // الفقاعة الخضراء من الجهة اليسرى
            Positioned(
              left: 50,
              top: 0,
              child: Container(
                width: 259,
                height: 73,
                decoration: const ShapeDecoration(
                  color: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                ),
              ),
            ),
            // نص الطبيب داخل الفقاعة
            Positioned(
              left: 66,
              top: 17,
              child: SizedBox(
                width: 230,
                child: Text(
                  text,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontFamily: 'Nunito',
                    height: 1.2,
                    letterSpacing: -0.24,
                  ),
                ),
              ),
            ),
            // توقيت الطبيب
            Positioned(
              left: 48,
              top: 77,
              child: Text(
                formatted,
                style: const TextStyle(
                  color: AppColors.textA6A3B8,
                  fontSize: 13,
                  fontFamily: 'Nunito',
                  height: 1.2,
                  letterSpacing: -0.24,
                ),
              ),
            ),
          ],
        ),
      );
    }
  }
}
