import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../controller/edit_profile_controller.dart';

class PasswordFieldItem extends GetView<EditProfileController> {
  const PasswordFieldItem({Key? key}) : super(key: key);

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
                width: 17,
                height: 17,
                color: AppColors.textA6A3B8,
              ),
              const SizedBox(width: 6),
              Text(
                'Şifre',
                style: AppTextStyles.body.copyWith(
                  color: AppColors.textA6A3B8,
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12), // المسافة المطلوبة هنا
          TextField(
            onTapOutside: (side) {
              FocusManager.instance.primaryFocus!.unfocus();
            },
            obscureText: !controller.showPassword.value,
            controller: TextEditingController(text: controller.password.value)
              ..selection = TextSelection.collapsed(
                offset: controller.password.value.length,
              ),
            decoration: InputDecoration(
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(vertical: 8),
              border: const UnderlineInputBorder(
                borderSide: BorderSide(color: AppColors.textA6A3B8),
              ),
              suffixIcon: IconButton(
                icon: Icon(
                  controller.showPassword.value
                      ? Icons.visibility
                      : Icons.visibility_off,
                  color: AppColors.textA6A3B8,
                ),
                onPressed:
                    () =>
                        controller.showPassword.value =
                            !controller.showPassword.value,
              ),
            ),
            onChanged: (v) => controller.password.value = v,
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
