import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'app_colors.dart';

class AppTextStyles {
  static TextStyle welcomeTitle = TextStyle(
    fontSize: 24.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.whiteFFFFFF,
  );

  static TextStyle header = TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeight.w700,
    color: AppColors.whiteFFFFFF,
  );

  static TextStyle subHeader = TextStyle(
    fontSize: 17.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.textA6A3B8,
  );

  static const TextStyle button = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.whiteFFFFFF,
    fontFamily: 'Nunito',
  );

    static TextStyle inputHint = TextStyle(
    fontSize: 16.sp,
    color: AppColors.grey600,
    fontWeight: FontWeight.w500,
  );

  static TextStyle body = TextStyle(fontSize: 14.sp, color: AppColors.textDark);
}
