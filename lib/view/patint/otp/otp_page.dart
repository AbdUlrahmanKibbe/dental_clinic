import 'package:animate_do/animate_do.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'controller/otp_controller.dart';
import 'widgets/otp_box.dart';
import 'widgets/primary_button.dart';
import 'widgets/cancel_button.dart';

class OtpPage extends StatelessWidget {
  const OtpPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OtpController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: FadeInDown(
          duration: const Duration(milliseconds: 200),
          child: AppBar(
            backgroundColor: AppColors.primary,
            elevation: 0,
            centerTitle: true,
            title: Text('Doğrulama Kodu', style: AppTextStyles.header),
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: AppColors.whiteFFFFFF),
              onPressed: () => Get.back(),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          children: [
            SizedBox(height: 64.h),

            FadeInUpBig(
              duration: const Duration(milliseconds: 200),
              child: SvgPicture.asset(
                'assets/images/logo-mezial.svg',
                width: 50.w,
                height: 50.w,
              ),
            ),

            SizedBox(height: 28.h),

            FadeInUpBig(
              duration: const Duration(milliseconds: 250),
              child: Text(
                'Kodu Girin',
                style: AppTextStyles.subHeader.copyWith(
                  color: AppColors.text898A8D,
                  fontWeight: FontWeight.w600,
                  fontSize: 28,
                ),
              ),
            ),

            SizedBox(height: 63.h),

            FadeInUpBig(
              duration: const Duration(milliseconds: 300),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (int i = 0; i < 4; i++) ...[
                    OtpBox(
                      controller: controller.textControllers[i],
                      focusNode: controller.focusNodes[i],
                      autoFocus: i == 0,
                      onChanged: (v) => controller.onCodeChanged(v, i),
                    ),
                    if (i < 3) SizedBox(width: 11.w),
                  ],
                ],
              ),
            ),

            SizedBox(height: 23.h),

            FadeInUpBig(
              duration: const Duration(milliseconds: 350),
              child: Obx(
                () => PrimaryButton(
                  onPressed: controller.verify,
                  enabled: controller.isButtonEnabled.value,
                ),
              ),
            ),

            SizedBox(height: 17.h),

            FadeInUpBig(
              duration: const Duration(milliseconds: 400),
              child: CancelButton(onPressed: controller.cancel),
            ),
          ],
        ),
      ),
    );
  }
}
