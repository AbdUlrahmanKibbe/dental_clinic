import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/core/data/notification_model.dart';

class DoctorNotificationItem extends StatelessWidget {
  final NotificationModel notification;
  final VoidCallback? onTap;
  const DoctorNotificationItem({Key? key, required this.notification, this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final color = AppColors.primary;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 20.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(6.r),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: SvgPicture.asset(
                notification.iconPath,
                width: 20.w, height: 20.h, color: color,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    notification.title,
                    style: AppTextStyles.body.copyWith(
                      fontSize: 15.sp, fontWeight: FontWeight.w600, color: AppColors.text898A8D
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    notification.timestamp,
                    style: AppTextStyles.body.copyWith(
                      fontSize: 12.sp, color: AppColors.text898A8D
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
