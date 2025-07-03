import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrivacyPolicyWidget extends StatelessWidget {
  const PrivacyPolicyWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '1.1 Kişisel Bilgiler',
            style: AppTextStyles.subHeader,
          ),
          SizedBox(height: 8.h),
          Padding(
            padding: EdgeInsets.only(left: 19.w),
            child: Text(
              'Dentisi, sizden topladığı kişisel bilgileri ...',
              style: AppTextStyles.body,
            ),
          ),
          // أكمل بقية الفقرات بنفس النمط...
        ],
      ),
    );
  }
}
