// lib/view/doctor/tasks_add/widgets/task_title_field.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/add_task_controller.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';

class TaskTitleField extends StatelessWidget {
  const TaskTitleField({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext cts) {
    final ctrl = Get.find<AddTaskController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Göre Başlığı',
          style: AppTextStyles.body.copyWith(color: AppColors.darkGray),
        ),
        const SizedBox(height: 8),
        TextField(
          onTapOutside: (side) {
            FocusManager.instance.primaryFocus!.unfocus();
          },
          controller: ctrl.titleController,
          decoration: InputDecoration(
            hintText: 'Başlık',
            hintStyle: AppTextStyles.inputHint,
            filled: true,
            fillColor: Colors.white,
            prefixIcon: const Icon(
              Icons.title,
              color: AppColors.textA6A3B8,
            ), // ← أيقونة هنا
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
            ),
          ),
        ),
      ],
    );
  }
}
