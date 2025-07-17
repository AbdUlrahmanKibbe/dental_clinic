
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/view/patint/home/controller/home_controller.dart';
import 'package:dental_clinic/view/patint/navigation/controller/navigation_controller.dart';

class PatientHomeAppBar extends GetView<HomeController> {
  @override
  Widget build(BuildContext context) {
    final navCtrl = Get.find<NavigationController>();

    return Container(
      height: 130,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.secondaryGradient],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      padding: const EdgeInsets.only(top: 60, left: 16, right: 16, bottom: 30),
      child: Row(
        children: [
          // دائرة الصورة الشخصية
          Container(
            width: 35,
            height: 35,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.whiteFFFFFF, width: 2),
            ),
            child: ClipOval(
              child: Obx(
                () => SvgPicture.asset(
                  controller.doctorImageUrl.value,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          const SizedBox(width: 30),

          // اسم الدكتور/المريض
          Expanded(
            child: Obx(
              () => Text(
                controller.doctorName.value,
                style: AppTextStyles.header.copyWith(
                  color: AppColors.whiteFFFFFF,
                ),
              ),
            ),
          ),

          // زر الإشعارات
          GestureDetector(
            onTap: () => navCtrl.changeTab(2),
            child: SvgPicture.asset(
              'assets/icons/ic_notification1.svg',
              color: AppColors.whiteFFFFFF,
              width: 24,
              height: 24,
            ),
          ),
        ],
      ),
    );
  }
}
