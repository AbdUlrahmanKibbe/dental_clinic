// lib/view/doctor/tasks_add/widgets/task_description_input.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/add_task_controller.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';

class TaskDescriptionInput extends StatelessWidget {
  const TaskDescriptionInput({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext cts) {
    final ctrl = Get.find<AddTaskController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Açıklama',
          style: AppTextStyles.body.copyWith(color: AppColors.darkGray),
        ),
        const SizedBox(height: 8),
        Stack(
          children: [
            TextField(
              onTapOutside: (side) {
                FocusManager.instance.primaryFocus!.unfocus();
              },
              controller: ctrl.descriptionController,
              minLines: 7,
              maxLines: 8,
              onChanged: (_) {},
              decoration: InputDecoration(
                hintText: 'Açıklama',
                hintStyle: AppTextStyles.inputHint,
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.fromLTRB(40, 12, 12, 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
                ),
              ),
            ),
            const Positioned(
              left: 12,
              top: 14,
              child: Icon(
                Icons.description_outlined,
                size: 22,
                color: AppColors.textA6A3B8,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
