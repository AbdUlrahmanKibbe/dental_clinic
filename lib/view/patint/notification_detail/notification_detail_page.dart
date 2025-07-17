import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/view/patint/notification_detail/controller/notification_detail_controller.dart';
import 'widgets/detail_bell.dart';
import 'widgets/detail_text.dart';
import 'widgets/detail_buttons.dart';

class NotificationDetailPage extends StatelessWidget {
  const NotificationDetailPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(NotificationDetailController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: FadeInUpBig(
          duration: const Duration(milliseconds: 250),
          child: AppBar(
            backgroundColor: AppColors.primary,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              color: AppColors.white,
              onPressed: Get.back,
            ),
            title: Text(
              'Bildirimler Detayı',
              style: AppTextStyles.header.copyWith(
                color: AppColors.white,
                fontSize: 20.sp,
              ),
            ),
            centerTitle: true,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 24.h),
              FadeInUpBig(
                duration: const Duration(milliseconds: 300),
                child: DetailBell(count: ctrl.notificationCount),
              ),
              SizedBox(height: 20.h),
              FadeInUpBig(
                duration: const Duration(milliseconds: 350),
                child: DetailText(),
              ),
              SizedBox(height: 20.h),
              FadeInUpBig(
                duration: const Duration(milliseconds: 400),
                child: DetailButtons(
                  onInfo: ctrl.onInfoTap,
                  onBook: ctrl.onBookTap,
                ),
              ),
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }
}
