// lib/view/doctor/tasks_add/page/add_task_page.dart
import 'package:dental_clinic/view/doctor/tasks_add/controller/add_task_controller.dart';
import 'package:dental_clinic/view/doctor/tasks_add/widgets/submit_task_button.dart';
import 'package:dental_clinic/view/doctor/tasks_add/widgets/task_assistant_selector.dart';
import 'package:dental_clinic/view/doctor/tasks_add/widgets/task_date_selector.dart';
import 'package:dental_clinic/view/doctor/tasks_add/widgets/task_description_input.dart';
import 'package:dental_clinic/view/doctor/tasks_add/widgets/task_title_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animate_do/animate_do.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';

class AddTaskPage extends StatelessWidget {
  const AddTaskPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(AddTaskController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: FadeInDown(
          duration: const Duration(milliseconds: 150),
          child: AppBar(
            backgroundColor: AppColors.primary,
            title: Text('Görev Ekle', style: AppTextStyles.header),
            leading: const BackButton(color: AppColors.white),
            centerTitle: true,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FadeInUp(
              duration: const Duration(milliseconds: 200),
              child: const TaskAssistantSelector(),
            ),
            const SizedBox(height: 16),
            FadeInUp(
              duration: const Duration(milliseconds: 300),
              child: const TaskTitleField(),
            ),
            const SizedBox(height: 16),
            FadeInUp(
              duration: const Duration(milliseconds: 400),
              child: const TaskDateSelector(),
            ),
            const SizedBox(height: 16),
            FadeInUp(
              duration: const Duration(milliseconds: 500),
              child: const TaskDescriptionInput(),
            ),
            const SizedBox(height: 50),
            FadeInUp(
              duration: const Duration(milliseconds: 600),
              child: const SubmitTaskButton(),
            ),
          ],
        ),
      ),
    );
  }
}
