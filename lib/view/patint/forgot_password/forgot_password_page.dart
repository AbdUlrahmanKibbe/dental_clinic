import 'package:animate_do/animate_do.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'controller/forgot_password_controller.dart';
import 'widgets/email_text_field.dart';
import 'widgets/rounded_button.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ForgotPasswordController());

    return Scaffold(
      backgroundColor: AppColors.white,

      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: FadeInUpBig(
          duration: const Duration(milliseconds: 200),
          child: AppBar(
            backgroundColor: AppColors.primary,
            leading: const BackButton(color: AppColors.white),
            title: Text(
              'Şifremi Unuttum',
              style: AppTextStyles.header.copyWith(color: AppColors.white),
            ),
            centerTitle: true,
            elevation: 0,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 64),

              FadeInUpBig(
                duration: const Duration(milliseconds: 250),
                child: SvgPicture.asset(
                  'assets/images/logo-mezial.svg',
                  width: 50,
                  height: 50,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 28),

              FadeInUpBig(
                duration: const Duration(milliseconds: 300),
                child: const Text(
                  'Şifremi Unuttum',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text898A8D,
                  ),
                ),
              ),

              const SizedBox(height: 9),

              FadeInUpBig(
                duration: const Duration(milliseconds: 350),
                child: const Text(
                  'Aşağıya e-posta adresinizi girin',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    color: AppColors.text898A8D,
                  ),
                ),
              ),

              const SizedBox(height: 59),

              FadeInUpBig(
                duration: const Duration(milliseconds: 400),
                child: const EmailTextField(),
              ),

              const SizedBox(height: 46),

              FadeInUpBig(
                duration: const Duration(milliseconds: 450),
                child: RoundedButton(
                  label: 'Şifre Yenile',
                  backgroundColor: AppColors.primary,
                  textColor: AppColors.white,
                  onPressed: controller.resetPassword,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
