// lib/f/profile_menu/presentation/pages/profile_menu_page.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:car_parts_store/f/core/constants/app_colors.dart';
import 'package:car_parts_store/f/home/presentation/widgets/custom_bottom_nav_bar.dart';
import '../controllers/profile_controller.dart';
import '../widgets/avatar_with_camera.dart';
import '../widgets/menu_option_tile.dart';

class ProfileMenuPage extends GetView<ProfileController> {
  const ProfileMenuPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text('Menu'),
        backgroundColor: AppColors.primary,
        leading: const BackButton(color: Colors.white),
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
        children: [
          // صورة البروفايل
          Obx(
            () => AvatarWithCamera(
              imagePath: controller.userAvatarPath.value,
            ),
          ),
          SizedBox(height: 12.h),

          // اسم المستخدم
          Obx(
            () => Text(
              controller.userName.value,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 4.h),

          // الـ handle
          Obx(
            () => Text(
              controller.userHandle.value,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14.sp,
                color: AppColors.textA6A3B8,
              ),
            ),
          ),
          SizedBox(height: 32.h),

          // قائمة الخيارات
          // نستخدم Obx فقط حول الجزء الذي يعيد بناء العناصر
          Obx(
            () => Column(
              children: controller.options
                  .map((opt) => MenuOptionTile(option: opt))
                  .toList(),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const CustomBottomNavBar(),
    );
  }
}
