
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/login_controller.dart';
import 'widgets/custom_text_field.dart';
import 'widgets/rounded_button.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        leading: const BackButton(color: AppColors.white),
        title: Text(
          'Giriş Yap',
          style: AppTextStyles.header.copyWith(color: AppColors.white),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 155),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextField(
                iconSvgPath: 'assets/icons/ic_email.svg',
                label: 'E-posta',
                hint: 'E-postanızı girin',
              ),
              const SizedBox(height: 20),
              CustomTextField(
                iconSvgPath: 'assets/icons/ic_lock.svg',
                label: 'Şifre',
                hint: 'Şifrenizi girin',
                obscureText: true,
                suffixIconSvgPath: 'assets/icons/ic_eye.svg',
              ),
              const SizedBox(height: 3),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: controller.goToForgotPassword,
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: const Size(0, 0),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text(
                      'Şifremi Unuttum',
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.primary,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 42),
              RoundedButton(
                label: 'Giriş Yap',
                backgroundColor: AppColors.primary,
                textColor: AppColors.white,
                onPressed: controller.login,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
