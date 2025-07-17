import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'controller/doctor_notification_detail_controller.dart';
import 'widgets/detail_bell_doctor.dart';
import 'widgets/detail_text_doctor.dart';

class DoctorNotificationDetailPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(DoctorNotificationDetailController());
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: FadeInUpBig(
          duration: const Duration(milliseconds: 200),
          child: AppBar(
            backgroundColor: AppColors.primary,
            leading: IconButton(
              onPressed: Get.back,
              icon: Icon(Icons.arrow_back, color: Colors.white),
            ),
            title: Text('Bildirim Detayı', style: AppTextStyles.header),
            centerTitle: true,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 24.h),
            FadeInUp(
              duration: const Duration(milliseconds: 300),
              child: DetailBellDoctor(count: ctrl.notificationCount),
            ),
            SizedBox(height: 20.h),
            FadeInUp(
              duration: const Duration(milliseconds: 350),
              child: DetailTextDoctor(),
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}
