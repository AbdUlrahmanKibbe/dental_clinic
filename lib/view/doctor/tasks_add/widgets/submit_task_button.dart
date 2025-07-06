// lib/view/doctor/tasks_add/widgets/submit_task_button.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/add_task_controller.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';

class SubmitTaskButton extends StatelessWidget {
  const SubmitTaskButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext cts) {
    final ctrl = Get.find<AddTaskController>();
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        onPressed: ctrl.submit,
        child: Text('Görev Ekle', style: AppTextStyles.button),
      ),
    );
  }
}
