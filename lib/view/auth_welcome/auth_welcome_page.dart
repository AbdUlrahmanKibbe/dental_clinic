
import 'package:animate_do/animate_do.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/auth_welcome_controller.dart';
import 'widgets/logo.dart';
import 'widgets/rounded_button.dart';

class AuthWelcomePage extends StatelessWidget {
  const AuthWelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AuthWelcomeController());

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primary, AppColors.secondaryGradient],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 49),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                FadeInUpBig(
                  duration: const Duration(milliseconds: 200),
                  child: const Logo(),
                ),

                const SizedBox(height: 131),

                FadeInUpBig(
                  duration: const Duration(milliseconds: 250),
                  child: Text(
                    'Ücretsiz hesap oluştur',
                    style: AppTextStyles.welcomeTitle,
                  ),
                ),

                const SizedBox(height: 50),

                FadeInUpBig(
                  duration: const Duration(milliseconds: 300),
                  child: RoundedButton(
                    label: 'Kayıt Ol',
                    backgroundColor: AppColors.primary,
                    textColor: AppColors.whiteFFFFFF,
                    onPressed: controller.goToRegister,
                  ),
                ),

                const SizedBox(height: 22),

                FadeInUpBig(
                  duration: const Duration(milliseconds: 350),
                  child: RoundedButton(
                    label: 'Giriş Yap',
                    backgroundColor: AppColors.whiteFFFFFF,
                    textColor: AppColors.primary,
                    onPressed: controller.goToLogin,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
