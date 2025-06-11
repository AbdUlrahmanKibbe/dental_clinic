import 'package:car_parts_store/f/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ServiceItem extends StatelessWidget {
  final String iconPath, title;
  const ServiceItem({Key? key, required this.iconPath, required this.title})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 75.w,
      height: 70.64.h,
      decoration: BoxDecoration(
        color: AppColors.whiteFFFFFF,
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: [BoxShadow(color: Colors.black12)],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(iconPath, width: 33.w, height: 34.h),
          SizedBox(height: 3.h),
          Text(
            title,
            style: TextStyle(fontSize: 10.sp, color: AppColors.textA6A3B8),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}