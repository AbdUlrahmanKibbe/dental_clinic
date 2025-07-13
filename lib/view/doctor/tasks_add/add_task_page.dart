import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/view/doctor/tasks_add/controller/add_task_controller.dart';
import 'package:dental_clinic/view/doctor/tasks_add/widgets/submit_task_button.dart';
import 'package:dental_clinic/view/doctor/tasks_add/widgets/task_assistant_selector.dart';
import 'package:dental_clinic/view/doctor/tasks_add/widgets/task_date_selector.dart';
import 'package:dental_clinic/view/doctor/tasks_add/widgets/task_description_input.dart';
import 'package:dental_clinic/view/doctor/tasks_add/widgets/task_title_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddTaskPage extends StatelessWidget {
  const AddTaskPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(AddTaskController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: AppBar(
          backgroundColor: AppColors.primary,
          title: Text('Görev Ekle', style: AppTextStyles.header),
          leading: const BackButton(color: AppColors.white),
          centerTitle: true,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            TaskAssistantSelector(),
            SizedBox(height: 16),
            TaskTitleField(),
            SizedBox(height: 16),
            TaskDateSelector(),
            SizedBox(height: 16),
            TaskDescriptionInput(),
            SizedBox(height: 50),
            SubmitTaskButton(),
          ],
        ),
      ),
    );
  }
}
