import 'package:animate_do/animate_do.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/view/doctor/navigation/controller/navigation_controller.dart';
import 'package:dental_clinic/view/patint/navigation/controller/navigation_controller.dart';
import 'package:dental_clinic/view/patint/notification/controller/notification_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'widgets/notification_list.dart';

class NotificationPage extends GetView<NotificationController> {
  const NotificationPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
dynamic navCtrl = Get.isRegistered<NavigationController>()
    ? Get.find<NavigationController>()
    : Get.find<DoctorNavigationController>();

final tab = navCtrl.currentIndex.value;
    return Obx(() {
      final tab = navCtrl.currentIndex.value;

      final pageKey = ValueKey(tab);

      return Scaffold(
        backgroundColor: AppColors.background,

        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: FadeInUpBig(
            key: pageKey, 
            duration: const Duration(milliseconds: 200),
            child: AppBar(
              automaticallyImplyLeading: false,
              backgroundColor: AppColors.primary,
              title: FadeInUpBig(
                key: pageKey, 
                duration: const Duration(milliseconds: 250),
                child: Text(
                  'Bildirimler',
                  style: AppTextStyles.header.copyWith(color: AppColors.white),
                ),
              ),
              centerTitle: true,
            ),
          ),
        ),

        body: SafeArea(
          child: FadeInUpBig(
            key: pageKey, 
            duration: const Duration(milliseconds: 300),
            child: const NotificationList(),
          ),
        ),
      );
    });
  }
}
