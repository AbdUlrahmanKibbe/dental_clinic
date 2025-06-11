import 'package:car_parts_store/f/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AvailableDoctorCard extends StatelessWidget {
  final String title, name, dateRange, imagePath;
  final VoidCallback onBook;

  const AvailableDoctorCard({
    Key? key,
    required this.title,
    required this.name,
    required this.dateRange,
    required this.imagePath,
    required this.onBook,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 248.w,
      height: 140.h,
      margin: EdgeInsets.only(right: 16.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.primary, AppColors.primary.withOpacity(0.5)],
        ),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Stack(
        children: [
          // صورة الدوكتر على اليمين بدون قلب
          Positioned(
            right: 4.w,
            top: 6.h,
            child: Container(
              width: 180.w,
              height: 180.h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),
                image: DecorationImage(
                  image: AssetImage(imagePath),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          // نص العنوان واسم الدكتور والتفاصيل بعمود واحد مع مسافة بينهما
          Positioned(
            left: 16.w,
            top: 16.h,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // العنوان الرئيسي
                Text(
                  title,
                  style: TextStyle(
                    color: AppColors.whiteFFFFFF,
                    fontSize: 12.sp,
                    height: 1.2,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                SizedBox(height: 12.h), // ← المسافة بين العنوان واسم الدكتور
                // اسم الدكتور
                Text(
                  name,
                  style: TextStyle(
                    color: AppColors.whiteFFFFFF,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                SizedBox(height: 4.h),

                // فترة التوفر
                Text(
                  dateRange,
                  style: TextStyle(
                    color: AppColors.whiteFFFFFF,
                    fontSize: 9.sp,
                    fontWeight: FontWeight.w300,
                  ),
                ),

                SizedBox(height: 8.h),

                // تقييم النجوم
                Row(
                  children: List.generate(5, (i) {
                    return Padding(
                      padding: EdgeInsets.only(right: 4.w),
                      child: Icon(
                        Icons.star,
                        size: 9.w,
                        color: AppColors.yellowFFFEC4,
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),

          // زر BOOK NOW
          Positioned(
            left: 22.w,
            bottom: 17.h,
            child: InkWell(
              onTap: onBook,
              borderRadius: BorderRadius.circular(3.r),
              child: Container(
                width: 48.w,
                height: 18.h,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(3.r),
                ),
                child: Text(
                  'BOOK NOW',
                  style: TextStyle(
                    color: AppColors.whiteFFFFFF,
                    fontSize: 6.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}