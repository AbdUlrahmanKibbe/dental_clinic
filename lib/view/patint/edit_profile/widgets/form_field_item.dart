import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../controller/edit_profile_controller.dart';

class FormFieldItem extends GetView<EditProfileController> {
  final String assetIcon; // مسار الأيقونة
  final String label;

  const FormFieldItem({Key? key, required this.assetIcon, required this.label})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final RxString field =
        label == 'Ad Soyad' ? controller.name : controller.phone;
    final type =
        label == 'Telefon Numarasi' ? TextInputType.phone : TextInputType.text;

    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SvgPicture.asset(
                assetIcon,
                width: 18,
                height: 18,
                color: AppColors.textA6A3B8,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: AppTextStyles.body.copyWith(
                  color: AppColors.textA6A3B8,
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12), // المسافة بين السطر والسطر السفلي
          TextField(
            onTapOutside: (event) {
              FocusManager.instance.primaryFocus!.unfocus();
            },
            keyboardType: type,
            controller: TextEditingController(text: field.value)
              ..selection = TextSelection.collapsed(offset: field.value.length),
            decoration: const InputDecoration(
              isDense: true,
              contentPadding: EdgeInsets.symmetric(vertical: 8),
              border: UnderlineInputBorder(
                borderSide: BorderSide(color: AppColors.textA6A3B8),
              ),
            ),
            onChanged: (v) => field.value = v,
            style: AppTextStyles.body.copyWith(
              color: AppColors.textA6A3B8,
              fontWeight: FontWeight.w400,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}
