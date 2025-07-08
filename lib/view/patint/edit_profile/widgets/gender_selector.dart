import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../controller/edit_profile_controller.dart';

class GenderSelector extends GetView<EditProfileController> {
  const GenderSelector({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SvgPicture.asset(
                'assets/icons/ic_lock.svg',
                width: 19,
                height: 19,
                color: AppColors.textA6A3B8,
              ),
              const SizedBox(width: 6),
              Text(
                'Cinsiyet',
                style: AppTextStyles.body.copyWith(
                  color: AppColors.textA6A3B8,
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12), // المسافة المطلوبة هنا
          TextFormField(
            onTapOutside: (side) {
              FocusManager.instance.primaryFocus!.unfocus();
            },
            readOnly: true, // حقل فقط للعرض
            controller: TextEditingController(text: controller.gender.value)
              ..selection = TextSelection.collapsed(
                offset: controller.gender.value.length,
              ),
            decoration: InputDecoration(
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(vertical: 8),
              border: const UnderlineInputBorder(
                borderSide: BorderSide(color: AppColors.textA6A3B8),
              ),
            ),
            style: AppTextStyles.body.copyWith(
              color: AppColors.textA6A3B8,
              fontWeight: FontWeight.w400,
              fontSize: 15,
            ),
          ),
        ],
      );
    });
  }
}
