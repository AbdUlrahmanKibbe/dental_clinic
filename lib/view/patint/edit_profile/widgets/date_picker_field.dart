import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../controller/edit_profile_controller.dart';

class DatePickerField extends GetView<EditProfileController> {
  const DatePickerField({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final d = controller.birthDate.value;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SvgPicture.asset(
                'assets/icons/ic_date.svg',
                width: 18,
                height: 18,
                color: AppColors.textA6A3B8,
              ),
              const SizedBox(width: 6),
              Text(
                'Doğum Tarihi',
                style: AppTextStyles.body.copyWith(
                  color: AppColors.textA6A3B8,
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12), // المسافة بين العنوان والحقل
          InkWell(
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: controller.birthDate.value,
                firstDate: DateTime(1900),
                lastDate: DateTime.now(),
              );
              if (picked != null) {
                controller.birthDate.value = picked;
              }
            },
            child: InputDecorator(
              decoration: InputDecoration(
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 8),
                border: const UnderlineInputBorder(
                  borderSide: BorderSide(color: AppColors.grey200),
                ),
              ),
              child: Text(
                '${d.day.toString().padLeft(2, '0')}-${d.month.toString().padLeft(2, '0')}-${d.year}',
                style: AppTextStyles.body.copyWith(
                  color: AppColors.textA6A3B8,
                  fontWeight: FontWeight.w400,
                  fontSize: 15,
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}
