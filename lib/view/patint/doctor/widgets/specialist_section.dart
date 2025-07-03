import 'package:dental_clinic/view/patint/doctor/controller/doctor_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'specialist_list_tile.dart';

class SpecialistSection extends GetView<DoctorController> {
  const SpecialistSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        children:
            controller.specialists
                .map((doc) => SpecialistListTile(data: doc))
                .toList(),
      ),
    );
  }
}
