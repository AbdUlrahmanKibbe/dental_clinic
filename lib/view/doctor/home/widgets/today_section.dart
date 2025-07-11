import 'package:animate_do/animate_do.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/view/doctor/home/controller/doctor_home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'appointment_card.dart';

class TodaySection extends GetView<DoctorHomeController> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FadeInUpBig(
          duration: const Duration(milliseconds: 300),
          child: Text(
            "Bugünün Randevuları",
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 16,
              color: AppColors.darkGray,
            ),
          ),
        ),
        const SizedBox(height: 8),
        ...List.generate(controller.todayAppointments.length, (index) {
          final appt = controller.todayAppointments[index];
          return FadeInUpBig(
            duration: Duration(milliseconds: 250 + index * 50),
            child: AppointmentCard(
              appt: appt,
              onComplete: () => controller.onAppointmentTap(appt),
              onDelay: () => controller.onDelay(appt),
            ),
          );
        }),
      ],
    );
  }
}
