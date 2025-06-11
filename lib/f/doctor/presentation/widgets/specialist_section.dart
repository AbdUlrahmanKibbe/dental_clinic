// lib/f/doctor/presentation/widgets/specialist_section.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_text_styles.dart';
import '../controllers/doctor_controller.dart';
import 'specialist_list_tile.dart';

class SpecialistSection extends GetView<DoctorController> {
  const SpecialistSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Specialist',
              style: AppTextStyles.subHeader.copyWith(fontSize: 20),
            ),
            TextButton(onPressed: () {}, child: const Text('See All')),
          ],
        ),

        const SizedBox(height: 8),
        Obx(
          () => Column(
            children:
                controller.specialists
                    .map((doctor) => SpecialistListTile(doctor: doctor))
                    .toList(),
          ),
        ),
      ],
    );
  }
}
