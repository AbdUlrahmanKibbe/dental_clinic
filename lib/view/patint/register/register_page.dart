import 'package:animate_do/animate_do.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/register_controller.dart';
import 'widgets/custom_text_field.dart';
import 'widgets/rounded_button.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RegisterController());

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
              'Kayıt Ol',
              style: AppTextStyles.header.copyWith(color: AppColors.white),
            ),
            centerTitle: true,
            elevation: 0,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 70.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FadeInUpBig(
                duration: const Duration(milliseconds: 200),
                child: CustomTextField(
                  iconSvgPath: 'assets/icons/ic_person.svg',
                  label: 'Ad Soyad',
                  hint: 'Adınızı ve soyadınızı girin',
                ),
              ),
              const SizedBox(height: 20),

              FadeInUpBig(
                duration: const Duration(milliseconds: 250),
                child: CustomTextField(
                  iconSvgPath: 'assets/icons/ic_email.svg',
                  label: 'E-posta',
                  hint: 'E-postanızı girin',
                  keyboardType: TextInputType.emailAddress,
                ),
              ),
              const SizedBox(height: 20),

              FadeInUpBig(
                duration: const Duration(milliseconds: 300),
                child: CustomTextField(
                  iconSvgPath: 'assets/icons/ic_phone1.svg',
                  label: 'Telefon Numarası',
                  hint: 'Telefon numaranızı girin',
                  keyboardType: TextInputType.phone,
                ),
              ),
              const SizedBox(height: 20),

              FadeInUpBig(
                duration: const Duration(milliseconds: 350),
                child: CustomTextField(
                  iconSvgPath: 'assets/icons/ic_lock.svg',
                  label: 'Şifre',
                  hint: 'Şifrenizi girin',
                  obscureText: true,
                  suffixIconSvgPath: 'assets/icons/ic_eye.svg',
                ),
              ),
              const SizedBox(height: 3),

              FadeInUpBig(
                duration: const Duration(milliseconds: 400),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      'Zaten hesabınız var mı? ',
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.textA6A3B8,
                      ),
                    ),
                    TextButton(
                      onPressed: controller.goToLogin,
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: const Size(0, 0),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(
                        'Giriş Yapın',
                        style: AppTextStyles.body.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              FadeInUpBig(
                duration: const Duration(milliseconds: 450),
                child: RoundedButton(
                  label: 'Kayıt OL',
                  backgroundColor: AppColors.primary,
                  textColor: AppColors.white,
                  onPressed: controller.register,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
