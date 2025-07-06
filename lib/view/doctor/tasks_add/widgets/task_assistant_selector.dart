// lib/view/doctor/tasks_add/widgets/task_assistant_selector.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/add_task_controller.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';

class TaskAssistantSelector extends StatelessWidget {
  const TaskAssistantSelector({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext cts) {
    final ctrl = Get.find<AddTaskController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Asistan Seç', style: AppTextStyles.body.copyWith(color: AppColors.darkGray)),
        const SizedBox(height: 8),
        Obx(() => GestureDetector(
          onTap: () {
            // هنا افتح BottomSheet أو Dialog لاختيار assistant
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
                const Icon(Icons.person_outline, color: AppColors.textA6A3B8),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    ctrl.selectedAssistant.value.isEmpty
                        ? 'Asistan Seç'
                        : ctrl.selectedAssistant.value,
                    style: ctrl.selectedAssistant.value.isEmpty
                        ? AppTextStyles.inputHint
                        : AppTextStyles.body,
                  ),
                ),
                const Icon(Icons.chevron_right, color: AppColors.textA6A3B8),
              ],
            ),
          ),
        )),
      ],
    );
  }
}
