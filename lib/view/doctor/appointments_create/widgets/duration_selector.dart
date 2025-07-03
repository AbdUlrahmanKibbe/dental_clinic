// lib/doctor/appointments_create/widget/duration_selector.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import '../controller/appointment_create_controller.dart';

class DurationSelector extends StatelessWidget {
  const DurationSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<AppointmentCreateController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Süre Seç',
          style: AppTextStyles.body.copyWith(color: AppColors.darkGray),
        ),
        const SizedBox(height: 8),
        Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: ShapeDecoration(
            color: Colors.white,
            shape: RoundedRectangleBorder(
              side: const BorderSide(color: Color(0xFFD1D5DB)),
              borderRadius: BorderRadius.circular(18),
            ),
          ),
          child: Row(
            children: [
              const Icon(Icons.timer, color: AppColors.textA6A3B8),
              const SizedBox(width: 8),

              // النص: placeholder أو المدة المختارة
              Expanded(
                child: Obx(() {
                  final label = ctrl.durationLabel;
                  return Text(
                    label ?? 'Süre Seç',
                    style:
                        label == null
                            ? AppTextStyles.inputHint
                            : AppTextStyles.body,
                  );
                }),
              ),

              // العمود الذي يحتوي السهمين فوق بعض
              Column(
                mainAxisSize: MainAxisSize.min, // ليتقلص حسب محتواه
                children: [
                  // أيقونة زيادة
                  GestureDetector(
                    onTap: ctrl.increaseDuration,
                    child: const Icon(
                      Icons.arrow_drop_up,
                      size: 20,
                      color: AppColors.textA6A3B8,
                    ),
                  ),
                  // مسافة بسيطة بين السهمين
                  const SizedBox(height: 1),
                  // أيقونة نقص
                  GestureDetector(
                    onTap: ctrl.decreaseDuration,
                    child: const Icon(
                      Icons.arrow_drop_down,
                      size: 20,
                      color: AppColors.textA6A3B8,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
