import 'package:car_parts_store/f/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SpecialistCard extends StatelessWidget {
  final String imagePath, name, specialty;
  const SpecialistCard({
    Key? key,
    required this.imagePath,
    required this.name,
    required this.specialty,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 112.w,
      height: 170.h,
      child: Stack(
        children: [
          // الخلفية البيضاء
          Positioned.fill(
            child: Container(
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
            ),
          ),
          // التدرج العلوي (لو حبيت تشابه الدزاين)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 117.h,
            child: Container(
              decoration: ShapeDecoration(
                gradient: LinearGradient(
                  begin: Alignment(0, -1),
                  end: Alignment(0, 1),
                  colors: [
                    AppColors.primary,
                    AppColors.primary.withOpacity(0.5),
                  ],
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
            ),
          ),
          // صورة التخصص
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 117.h,
            child: Container(
              decoration: ShapeDecoration(
                image: DecorationImage(
                  image: AssetImage(imagePath),
                  fit: BoxFit.cover,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
            ),
          ),
          // النص في الأسفل
          Positioned(
            left: 15.w,
            top: 125.h,
            child: SizedBox(
              width: 82.w,
              height: 37.h,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      color: AppColors.textA6A3B8,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    specialty,
                    style: TextStyle(
                      color: AppColors.textA6A3B8,
                      fontSize: 9.sp,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}