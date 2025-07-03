import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/view/patint/edit_profile/controller/edit_profile_controller.dart';
import 'package:dental_clinic/view/patint/edit_profile/widgets/date_picker_field.dart';
import 'package:dental_clinic/view/patint/edit_profile/widgets/form_field_item.dart';
import 'package:dental_clinic/view/patint/edit_profile/widgets/gender_selector.dart';
import 'package:dental_clinic/view/patint/edit_profile/widgets/password_field_item.dart';
import 'package:dental_clinic/view/patint/edit_profile/widgets/profile_image_picker.dart';
import 'package:dental_clinic/view/patint/edit_profile/widgets/save_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animate_do/animate_do.dart'; 

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(EditProfileController());

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: FadeInUpBig(
          duration: const Duration(milliseconds: 200),
          child: AppBar(
            backgroundColor: AppColors.primary,
            leading: const BackButton(color: AppColors.whiteFFFFFF),
            title: Text('Edit profile', style: AppTextStyles.header),
            centerTitle: true,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              FadeInUpBig(
                duration: const Duration(milliseconds: 250),
                child: const SizedBox(height: 18),
              ),

              FadeInUpBig(
                duration: const Duration(milliseconds: 300),
                child: const ProfileImagePicker(),
              ),

              FadeInUpBig(
                duration: const Duration(milliseconds: 350),
                child: const SizedBox(height: 13),
              ),

              FadeInUpBig(
                duration: const Duration(milliseconds: 400),
                child: const FormFieldItem(
                  assetIcon: 'assets/icons/ic_person.svg',
                  label: 'Ad Soyad',
                ),
              ),

              FadeInUpBig(
                duration: const Duration(milliseconds: 450),
                child: const SizedBox(height: 16),
              ),

              FadeInUpBig(
                duration: const Duration(milliseconds: 500),
                child: const FormFieldItem(
                  assetIcon: 'assets/icons/ic_phone.svg',
                  label: 'Telefon Numarasi',
                ),
              ),

              FadeInUpBig(
                duration: const Duration(milliseconds: 550),
                child: const SizedBox(height: 16),
              ),

              FadeInUpBig(
                duration: const Duration(milliseconds: 600),
                child: const PasswordFieldItem(),
              ),

              FadeInUpBig(
                duration: const Duration(milliseconds: 650),
                child: const SizedBox(height: 16),
              ),

              FadeInUpBig(
                duration: const Duration(milliseconds: 700),
                child: const GenderSelector(),
              ),

              FadeInUpBig(
                duration: const Duration(milliseconds: 750),
                child: const SizedBox(height: 16),
              ),

              FadeInUpBig(
                duration: const Duration(milliseconds: 800),
                child: const DatePickerField(),
              ),

              FadeInUpBig(
                duration: const Duration(milliseconds: 850),
                child: const SizedBox(height: 29),
              ),

              FadeInUpBig(
                duration: const Duration(milliseconds: 900),
                child: const SaveButton(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
