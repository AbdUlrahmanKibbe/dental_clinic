import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InfoSection extends StatelessWidget {
  final String title;
  final List<String> paragraphs;

  const InfoSection({Key? key, required this.title, required this.paragraphs})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.subHeader.copyWith(
            fontWeight: FontWeight.w700,
            color: AppColors.black1A212A,
            fontSize: 13,
          ),
        ),
        SizedBox(height: 8.h),

        ...List.generate(paragraphs.length * 2 - 1, (i) {
          if (i.isEven) {
            final idx = i ~/ 2;
            return Padding(
              padding: EdgeInsets.only(left: 19.w),
              child: Text(
                paragraphs[idx],
                style: AppTextStyles.body.copyWith(
                  color: AppColors.black1A212A,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            );
          } else {
            return Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 20.w),
              child: Divider(color: AppColors.grey200, thickness: 1),
            );
          }
        }),

        SizedBox(height: 16.h),
      ],
    );
  }
}
