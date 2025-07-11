// // lib/doctor/patients/widgets/patient_item.dart

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:dental_clinic/routes/app_routes.dart';
// import 'package:dental_clinic/core/constants/app_colors.dart';

// class PatientItem extends StatelessWidget {
//   final Map<String, String> patient;

//   const PatientItem({super.key, required this.patient});

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         Get.toNamed(
//           AppRoutes.patientProfile,
//           arguments: {
//             'imagePath': patient['imagePath']!,
//             'name': patient['name']!,
//             'phone': patient['phone'] ?? '+90 551 069 15 61',
//           },
//         );
//       },
//       child: Container(
//         margin: const EdgeInsets.symmetric(vertical: 6),
//         padding: const EdgeInsets.all(12),
//         decoration: BoxDecoration(
//           color: AppColors.white,
//           borderRadius: BorderRadius.circular(24),
//           boxShadow: const [
//             BoxShadow(
//               color: Color(0x050F172A),
//               blurRadius: 16,
//               offset: Offset(0, 8),
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             CircleAvatar(
//               radius: 24,
//               backgroundImage: AssetImage(patient['imagePath']!),
//             ),
//             const SizedBox(width: 12),
//             Expanded(child: Text(patient['name']!)),
//             const Icon(
//               Icons.arrow_forward_ios,
//               size: 16,
//               color: AppColors.textA6A3B8,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// lib/doctor/patients/widgets/patient_item.dart
// lib/doctor/patients/widgets/patient_item.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dental_clinic/view/doctor/appointments_create/controller/appointment_create_controller.dart';
import 'package:dental_clinic/routes/app_routes.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';

class PatientItem extends StatelessWidget {
  final Map<String, String> patient;

  const PatientItem({super.key, required this.patient});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // إذا الكنترولر موجود معناها جايين من صفحة إنشاء الموعد
        if (Get.isRegistered<AppointmentCreateController>()) {
          Get.find<AppointmentCreateController>().pickPatient(patient['name']!);
          Get.back(); // رجوع لإنشاء الموعد
        } else {
          // وإلّا ننتقل إلى بروفايل المريض
          Get.toNamed(
            AppRoutes.patientProfile,
            arguments: {
              'imagePath': patient['imagePath']!,
              'name': patient['name']!,
              'phone': patient['phone'] ?? '+90 551 069 15 61',
            },
          );
        }
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: const [
            BoxShadow(
              color: Color(0x050F172A),
              blurRadius: 16,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundImage: AssetImage(patient['imagePath']!),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                patient['name']!,
                style: const TextStyle(
                  color: AppColors.darkGray,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppColors.textA6A3B8,
            ),
          ],
        ),
      ),
    );
  }
}
