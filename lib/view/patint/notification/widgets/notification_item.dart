

import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/core/data/notification_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NotificationItem extends StatelessWidget {
  final NotificationModel notification;
  const NotificationItem({Key? key, required this.notification})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    const iconColors = [
      Color(0xFFFFA873),
      Color(0xFF5554DB),
      Color(0xFFA079EC),
    ];
    final color = iconColors[notification.id % iconColors.length];

    const highlight = 'Profili tamamla';

    String raw = notification.title.replaceAll(RegExp(r'\n\s+'), '\n');

    Widget titleWidget;
    if (raw.contains(highlight)) {
      final parts = raw.split(highlight);
      final before = parts[0];
      final after = parts.length > 1 ? parts[1] : '';

      titleWidget = RichText(
        text: TextSpan(
          style: AppTextStyles.body.copyWith(
            fontSize: 15.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textA6A3B8,
          ),
          children: [
            TextSpan(text: before),
            TextSpan(
              text: highlight,
              style: AppTextStyles.body.copyWith(
                fontSize: 15.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
            if (after.isNotEmpty) TextSpan(text: after),
          ],
        ),
      );
    } else {
      titleWidget = Text(
        raw,
        style: AppTextStyles.body.copyWith(
          fontSize: 15.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.textA6A3B8,
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                titleWidget,
                const SizedBox(height: 4),
                Text(
                  notification.timestamp,
                  style: AppTextStyles.body.copyWith(
                    fontSize: 12.sp,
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
