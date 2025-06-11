import 'package:car_parts_store/f/core/constants/app_colors.dart';
import 'package:car_parts_store/f/home/presentation/controllers/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class HeaderWidget extends GetView<HomeController> {
  const HeaderWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40.r,
          height: 40.r,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5.r),
            image: DecorationImage(
              image: AssetImage('assets/images/img_mask.png'),
              fit: BoxFit.cover,
            ),
          ),
        ),

        SizedBox(width: 12.w),
        Expanded(
          child: Obx(
            () => Text(
              controller.welcomeText.value,
              style: TextStyle(
                fontSize: 17.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textA6A3B8,
              ),
            ),
          ),
        ),
        SvgPicture.asset(
          'assets/icons/search.svg',
          width: 21.r,
          height: 21.r,
          color: AppColors.textA6A3B8,
        ),

        SizedBox(width: 16.w),

        SvgPicture.asset(
          'assets/icons/notification.svg',
          width: 19.r,
          height: 22.r,
          color: AppColors.textA6A3B8,
        ),
      ],
    );
  }
}