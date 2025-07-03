import 'package:dental_clinic/routes/app_routes.dart';
import 'package:dental_clinic/view/doctor/appointments_create/controller/appointment_create_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';

class PatientSelector extends StatelessWidget {
  const PatientSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<AppointmentCreateController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Hasta Seç',
          style: AppTextStyles.body.copyWith(color: AppColors.darkGray),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () {
            Get.toNamed(AppRoutes.patients);
          },
          child: Container(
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
                const Icon(Icons.person, color: AppColors.textA6A3B8),
                const SizedBox(width: 8),
                Obx(() {
                  final name = ctrl.selectedPatient.value;
                  return Text(
                    name ?? 'Hasta Seç',
                    style:
                        name == null
                            ? AppTextStyles.inputHint
                            : AppTextStyles.body,
                  );
                }),
                const Spacer(),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: AppColors.textA6A3B8,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
