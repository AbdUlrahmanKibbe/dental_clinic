import 'package:animate_do/animate_do.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/view/patint/password_reset/controller/password_reset_controller.dart';
import 'package:dental_clinic/view/patint/password_reset/widgets/password_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PasswordResetPage extends StatelessWidget {
  const PasswordResetPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PasswordResetController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: FadeInUpBig(
          duration: const Duration(milliseconds: 150),
          child: AppBar(
            backgroundColor: AppColors.primary,
            leading: const BackButton(color: AppColors.white),
            centerTitle: true,
            title: Text(
              'Şifre Yenileme',
              style: AppTextStyles.header.copyWith(color: AppColors.white),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 64.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              FadeInUpBig(
                duration: const Duration(milliseconds: 200),
                child: Center(
                  child: SvgPicture.asset(
                    'assets/images/logo-mezial.svg',
                    width: 50.w,
                    height: 50.w,
                  ),
                ),
              ),

              SizedBox(height: 28.h),

              FadeInUpBig(
                duration: const Duration(milliseconds: 250),
                child: Text(
                  'Şifre Yenileme',
                  style: AppTextStyles.subHeader.copyWith(
                    color: AppColors.textA6A3B8,
                    fontSize: 28,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              SizedBox(height: 66.h),

              FadeInUpBig(
                duration: const Duration(milliseconds: 300),
                child: PasswordField(
                  controller: controller.passwordCtl,
                  hintText: 'Şifre',
                ),
              ),

              SizedBox(height: 18.h),

              FadeInUpBig(
                duration: const Duration(milliseconds: 350),
                child: PasswordField(
                  controller: controller.confirmPasswordCtl,
                  hintText: 'Şifre Doğrulama',
                ),
              ),

              SizedBox(height: 36.h),

              FadeInUpBig(
                duration: const Duration(milliseconds: 400),
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    minimumSize: Size(double.infinity, 50.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ),
                  child: Text(
                    'Şifreyi Değiştir',
                    style: AppTextStyles.button.copyWith(
                      color: AppColors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
