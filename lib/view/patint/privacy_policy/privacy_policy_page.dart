import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/view/patint/privacy_policy/controllers/privacy_policy_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'widgets/info_section.dart';

class PrivacySecurityPage extends StatelessWidget {
  const PrivacySecurityPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context, designSize: const Size(375, 812));

    final controller = Get.put(PrivacySecurityController());

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: FadeInUpBig(
          duration: const Duration(milliseconds: 200),
          child: AppBar(
            backgroundColor: AppColors.primary,
            title: Text('Gizlilik ve Güvenlik', style: AppTextStyles.header),
            centerTitle: true,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: AppColors.whiteFFFFFF),
              onPressed: () => Get.back(),
            ),
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 22.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FadeInUpBig(
              duration: const Duration(milliseconds: 220),
              child: Padding(
                padding: EdgeInsets.only(bottom: 32.h),
                child: Center(
                  child: Text(
                    'Gizlilik ve Güvenlik',
                    style: AppTextStyles.subHeader.copyWith(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.black1A212A,
                    ),
                  ),
                ),
              ),
            ),

            for (var i = 0; i < controller.sections.length; i++)
              FadeInUpBig(
                duration: Duration(milliseconds: 250 + i * 50),
                child: InfoSection(
                  title: controller.sections[i].title,
                  paragraphs: controller.sections[i].paragraphs,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
