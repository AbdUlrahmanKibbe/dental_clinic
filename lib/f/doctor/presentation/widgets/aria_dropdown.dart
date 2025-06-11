import 'package:car_parts_store/f/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/doctor_controller.dart';

class AriaDropdown extends GetView<DoctorController> {
  const AriaDropdown({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => DropdownButton<String>(
        value: controller.selectedArea.value,
        underline: const SizedBox(),
        dropdownColor: AppColors.whiteFFFFFF,

        iconEnabledColor: AppColors.whiteFFFFFF,
        items: controller.areas
            .map((a) => DropdownMenuItem(value: a, child: Text(a)))
            .toList(),
        onChanged: controller.onAreaChanged,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
