// lib/f/notification/presentation/widgets/notification_item.dart

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/constants/app_colors.dart';
import '../../data/models/notification_model.dart';

class NotificationItem extends StatelessWidget {
  final NotificationModel notification;
  const NotificationItem({Key? key, required this.notification})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    const iconColors = [
      Color(0xFFFFA873), // أحمر فاتح
      Color(0xFF5554DB), // أزرق فاتح
      Color(0xFFFFA873), // برتقالي فاتح
      Color(0xFF81C784), // أخضر فاتح
      Color(0xFFA079EC), // بنفسجي فاتح
    ];
    final color = iconColors[notification.id % iconColors.length];

    // عنوان الإشعار (يدعم تلوين "Complete Profile")
    Widget titleWidget;
    if (notification.title.contains('Complete Profile')) {
      final parts = notification.title.split('Complete Profile');
      titleWidget = RichText(
        text: TextSpan(
          style: AppTextStyles.body.copyWith(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: AppColors.textA6A3B8,
          ),
          children: [
            TextSpan(text: parts[0]),
            TextSpan(
              text: 'Complete Profile',
              style: AppTextStyles.body.copyWith(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      );
    } else {
      titleWidget = Text(
        notification.title,
        style: AppTextStyles.body.copyWith(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppColors.textA6A3B8,
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start, // المحاذاة عند الأعلى
        children: [
          // الأيقونة
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(5),
            ),
            child: SvgPicture.asset(
              notification.iconPath,
              width: 17,
              height: 15,
              color: color,
            ),
          ),

          const SizedBox(width: 12),

          // النصوص
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                titleWidget,
                const SizedBox(height: 4),
                Text(
                  notification.timestamp,
                  style: AppTextStyles.body.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
