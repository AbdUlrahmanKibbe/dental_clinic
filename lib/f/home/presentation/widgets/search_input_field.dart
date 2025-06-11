import 'package:car_parts_store/f/core/constants/app_colors.dart';
import 'package:car_parts_store/f/home/presentation/controllers/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class SearchInputField extends GetView<HomeController> {
  const SearchInputField({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46.h,
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: AppColors.whiteFFFFFF,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            'assets/icons/search.svg',
            width: 21.r,
            height: 21.r,
            color: AppColors.textA6A3B8,
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: TextField(
              controller: controller.searchController,
              decoration: InputDecoration.collapsed(
                hintText: controller.searchPlaceholder.value,
                hintStyle: TextStyle(
                  fontSize: 17.sp,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF3C3C4399),
                ),
              ),
            ),
          ),
          SvgPicture.asset(
            'assets/icons/notification.svg',
            width: 24.r,
            height: 22.r,

            color: AppColors.textA6A3B8,
          ),
        ],
      ),
    );
  }
}
