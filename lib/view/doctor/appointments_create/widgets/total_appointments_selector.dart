// lib/widgets/total_appointments_selector.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import '../controller/appointment_create_controller.dart';

class TotalAppointmentsSelector extends StatelessWidget {
  const TotalAppointmentsSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<AppointmentCreateController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Toplam Randevu Sayısı',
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
              const Icon(
                Icons.format_list_numbered,
                color: AppColors.textA6A3B8,
              ),
              const SizedBox(width: 8),

              // عرض العدد بشكل ديناميكي
              Expanded(
                child: Obx(
                  () => Text(
                    '${ctrl.totalAppointments.value} Randevu',
                    style: AppTextStyles.inputHint,
                  ),
                ),
              ),

              // عمود السهمين (زيادة/نقصان)
              SizedBox(
                width: 24, // عرض ثابت حتى لا يضغط على نص الـ Expanded
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment:
                      MainAxisAlignment.center, // محاذاة عمودية للوسط
                  children: [
                    // زر الزيادة
                    GestureDetector(
                      onTap: ctrl.increaseTotalAppointments,
                      behavior: HitTestBehavior.opaque,
                      child: const Icon(
                        Icons.arrow_drop_up,
                        size: 20,
                        color: AppColors.textA6A3B8,
                      ),
                    ),
                    const SizedBox(height: 1), // مسافة بسيطة بين السهمين
                    // زر النقصان
                    GestureDetector(
                      onTap: ctrl.decreaseTotalAppointments,
                      behavior: HitTestBehavior.opaque,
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
