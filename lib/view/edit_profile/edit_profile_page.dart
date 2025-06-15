
import 'package:car_parts_store/core/constants/app_colors.dart';
import 'package:car_parts_store/core/constants/app_text_styles.dart';
import 'package:car_parts_store/view/edit_profile/controller/edit_profile_controller.dart';
import 'package:car_parts_store/view/edit_profile/widgets/date_picker_field.dart';
import 'package:car_parts_store/view/edit_profile/widgets/form_field_item.dart';
import 'package:car_parts_store/view/edit_profile/widgets/gender_selector.dart';
import 'package:car_parts_store/view/edit_profile/widgets/password_field_item.dart';
import 'package:car_parts_store/view/edit_profile/widgets/profile_image_picker.dart';
import 'package:car_parts_store/view/edit_profile/widgets/save_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // إنشاء الكونترولر مع بيانات افتراضية
    final ctrl = Get.put(EditProfileController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        leading: const BackButton(color: AppColors.whiteFFFFFF),
        title: Text('Edit profile', style: AppTextStyles.header),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: const [
              SizedBox(height: 18),
              ProfileImagePicker(),
              SizedBox(height: 13),
              FormFieldItem(
                assetIcon: 'assets/icons/ic_person.svg',
                label: 'Ad Soyad',
              ),
              SizedBox(height: 16),
              FormFieldItem(
                assetIcon: 'assets/icons/ic_phone.svg',
                label: 'Telefon Numarasi',
              ),
              SizedBox(height: 16),
              PasswordFieldItem(),
              SizedBox(height: 16),
              GenderSelector(),
              SizedBox(height: 16),
              DatePickerField(),
              SizedBox(height: 29),
              SaveButton(),
              SizedBox(height: 5),
            ],
          ),
        ),
      ),
    );
  }
}
