import 'package:dental_clinic/view/doctor/appointments_create/controller/appointment_create_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';

class DescriptionInput extends StatelessWidget {
  const DescriptionInput({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<AppointmentCreateController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Açıklama',
              style: AppTextStyles.body.copyWith(color: AppColors.darkGray),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Stack(
          children: [
            TextField(
              onTapOutside: (side) {
                FocusManager.instance.primaryFocus!.unfocus();
              },
              minLines: 7,
              maxLines: 8,
              onChanged: ctrl.setDescription,
              decoration: InputDecoration(
                hintText: 'Açıklama',
                hintStyle: AppTextStyles.inputHint,
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.fromLTRB(
                  40,
                  12,
                  12,
                  12,
                ), // نترك مساحة للأيقونة
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
                ),
              ),
            ),

            // ✅ الأيقونة في الزاوية اليسرى العلوية داخل الحقل
            const Positioned(
              top: 14,
              left: 12,
              child: Icon(
                Icons.description_outlined,
                size: 22,
                color: AppColors.textA6A3B8,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
