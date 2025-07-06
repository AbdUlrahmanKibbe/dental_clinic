// lib/view/doctor/tasks_add/widgets/task_date_selector.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/add_task_controller.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:intl/intl.dart';

class TaskDateSelector extends StatelessWidget {
  const TaskDateSelector({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext cts) {
    final ctrl = Get.find<AddTaskController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // عنوان الحقل
        Text(
          'Yapılması Gereken Tarih',
          style: AppTextStyles.body.copyWith(color: AppColors.darkGray),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () async {
            final now = DateTime.now();
            final picked = await showDatePicker(
              context: cts,
              initialDate: now,
              firstDate: DateTime(2020),
              lastDate: DateTime(2100),
            );
            if (picked != null) ctrl.pickDate(picked);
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
                const Icon(Icons.calendar_today, color: AppColors.textA6A3B8),
                const SizedBox(width: 8),
                Obx(() {
                  final dt = ctrl.selectedDate.value;
                  return Text(
                    // نص التلميح داخل الحقل
                    dt == null
                        ? 'Tarih Seç'
                        : DateFormat('dd.MM.yyyy').format(dt),
                    style:
                        dt == null
                            ? AppTextStyles.inputHint
                            : AppTextStyles.body,
                  );
                }),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
