
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/view/password_reset/controller/password_reset_controller.dart';
import 'package:dental_clinic/view/password_reset/widgets/password_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PasswordResetPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PasswordResetController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        leading: BackButton(color: AppColors.white),
        centerTitle: true,
        title: Text(
          'Şifre Yenileme',
          style: AppTextStyles.header.copyWith(color: AppColors.white),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 64.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: SvgPicture.asset(
                  'assets/images/logo2.svg',
                  width: 50.w,
                  height: 50.w,
                ),
              ),

              SizedBox(height: 28.h),
              Text(
                'Şifre Yenileme',
                style: AppTextStyles.subHeader.copyWith(
                  color: AppColors.textA6A3B8,
                  fontSize: 28,
                ),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 66.h),
              PasswordField(
                controller: controller.passwordCtl,
                hintText: 'Şifre',
              ),
              SizedBox(height: 18.h),
              PasswordField(
                controller: controller.confirmPasswordCtl,
                hintText: 'Şifre Doğrulama',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
