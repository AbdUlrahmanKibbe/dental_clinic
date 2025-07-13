
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/svg.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/view/doctor/home/controller/doctor_home_controller.dart';
import 'package:dental_clinic/view/doctor/navigation/controller/navigation_controller.dart'; // ← استيراد

class HomeAppBar extends GetView<DoctorHomeController> {
  @override
  Widget build(BuildContext context) {
    final navCtrl = Get.find<DoctorNavigationController>();
    
    return Container(
      height: 140,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.secondaryGradient],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      padding: EdgeInsets.only(top: 40, left: 16, right: 16, bottom: 30),
      child: Row(
        children: [
          // صورة البروفايل واسم الدكتور كما كان...
          Container(
            width: 35,
            height: 35,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.white, width: 2),
            ),
            child: ClipOval(
              child: Image.asset(
                controller.avatarAsset.value,
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 30),
          Expanded(
            child: Text(controller.name.value, style: AppTextStyles.header),
          ),

          // زر الإشعارات
          GestureDetector(
            onTap: () {
              navCtrl.changeTab(2);
            },
            child: SvgPicture.asset(
              'assets/icons/ic_notification1.svg',
              color: AppColors.white,
              width: 24,
              height: 24,
            ),
          ),
        ],
      ),
    );
  }
}
