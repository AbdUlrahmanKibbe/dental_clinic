// lib/widgets/frequency_selector.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import '../controller/appointment_create_controller.dart';

class FrequencySelector extends StatelessWidget {
  const FrequencySelector({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<AppointmentCreateController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Kaç Haftada Bir Yenilensin',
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
              const Icon(Icons.repeat, color: AppColors.textA6A3B8),
              const SizedBox(width: 8),

              // نص متغير بحسب العدد الحالي
              Expanded(
                child: Obx(
                  () => Text(
                    '${ctrl.frequencyWeeks.value} Haftada Bir Yenilensin',
                    style: AppTextStyles.inputHint,
                  ),
                ),
              ),

              // عمود السهمين (زيادة/نقصان)
              SizedBox(
                width: 24,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // زر الزيادة
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: ctrl.increaseFrequency,
                      child: const Icon(
                        Icons.arrow_drop_up,
                        size: 20,
                        color: AppColors.textA6A3B8,
                      ),
                    ),
                    const SizedBox(height: 2),
                    // زر النقصان
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: ctrl.decreaseFrequency,
                      child: const Icon(
                        Icons.arrow_drop_down,
                        size: 20,
                        color: AppColors.textA6A3B8,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
