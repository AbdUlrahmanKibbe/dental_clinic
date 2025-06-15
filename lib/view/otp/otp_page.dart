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
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OtpController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        centerTitle: true,
        title: Text('Doğrulama Kodu', style: AppTextStyles.header),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppColors.whiteFFFFFF),
          onPressed: () => Get.back(),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          children: [
            SizedBox(height: 64.h),
            SvgPicture.asset(
              'assets/images/logo2.svg',
              width: 50.w,
              height: 50.w,
            ),
            SizedBox(height: 28.h),
            Text(
              'Kodu Girin',
              style: AppTextStyles.subHeader.copyWith(
                color: AppColors.text898A8D,
                fontWeight: FontWeight.w600,
                fontSize: 28,
              ),
            ),
            SizedBox(height: 63.h),
            Row(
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
            SizedBox(height: 23.h),
            Obx(
              () => PrimaryButton(
                onPressed: controller.verify,
                enabled: controller.isButtonEnabled.value,
              ),
            ),
            SizedBox(height: 17.h),
            CancelButton(onPressed: controller.cancel),
          ],
        ),
      ),
    );
  }
}
