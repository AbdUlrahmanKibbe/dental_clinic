// lib/view/doctor/tasks/page/tasks_page.dart
import 'package:dental_clinic/routes/app_routes.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/view/doctor/tasks/controller/tasks_controller.dart';
import 'package:dental_clinic/view/doctor/tasks/widgets/tasks_list.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animate_do/animate_do.dart';

class TasksPage extends StatelessWidget {
  const TasksPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // تسجيل أو استرجاع الكونترولر
    final tasksCtrl = Get.put(TasksController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: FadeInDown(
          duration: const Duration(milliseconds: 200),
          child: AppBar(
            backgroundColor: AppColors.primary,
            title: Text('Görevler', style: AppTextStyles.header),
            iconTheme: IconThemeData(color: AppColors.whiteFFFFFF),
            centerTitle: true,
            actions: [
              IconButton(
                iconSize: 30,
                icon: const Icon(Icons.add, color: Colors.white),
                onPressed: () async {
                  // نفتح صفحة الإضافة وننتظر النتيجة
                  final result = await Get.toNamed(AppRoutes.add_tasks);
                  if (result != null && result is Map<String, dynamic>) {
                    tasksCtrl.addTask(result);
                  }
                },
              ),
            ],
          ),
        ),
      ),
      body: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 25, vertical: 28),
        child: TasksList(),
      ),
    );
  }
}
