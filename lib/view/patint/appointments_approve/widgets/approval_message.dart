
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/view/patint/appointments_approve/controller/appointments_approve_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ApprovalMessage extends StatelessWidget {
  const ApprovalMessage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AppointmentsApproveController>();
    return Column(
      children: [
        const SizedBox(height: 24),
        Icon(Icons.thumb_up_alt, size: 90, color: AppColors.primary),
        const SizedBox(height: 55),
        Text(
          'Teşekkürler!',
          style: AppTextStyles.header.copyWith(
            color: AppColors.textA6A3B8,
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          'Randevunuz oluşturuldu.',
          style: AppTextStyles.header.copyWith(color: AppColors.textA6A3B8),
        ),
        const SizedBox(height: 25),
        Text(
          '${c.doctorName.value} ile ${c.appointmentDate.value} saat ${c.appointmentTime.value} için randevu aldınız.',
          textAlign: TextAlign.center,
          style: AppTextStyles.body.copyWith(
            color: AppColors.textA6A3B8,
            fontSize: 18,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
