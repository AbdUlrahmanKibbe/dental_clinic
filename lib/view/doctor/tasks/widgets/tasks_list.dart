import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animate_do/animate_do.dart';
import 'package:dental_clinic/view/doctor/tasks/controller/tasks_controller.dart';
import 'package:dental_clinic/view/doctor/tasks/widgets/task_item.dart';
import 'package:dental_clinic/routes/app_routes.dart';

class TasksList extends StatelessWidget {
  const TasksList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TasksController>();

    return Obx(() {
      final list = controller.tasks;
      if (list.isEmpty) {
        return const Center(child: Text('Görev bulunamadı'));
      }
      return ListView.builder(
        itemCount: list.length,
        itemBuilder: (context, index) {
          final t = list[index];
          return FadeInUp(
            duration: Duration(milliseconds: 200 + index * 100),
            child: TaskItem(
              name: t['name'] as String,
              title: t['title'] as String,
              date: t['date'] as String,
              avatar: t['avatar'] as String,
              onTap: () => Get.toNamed(AppRoutes.add_tasks),
            ),
          );
        },
      );
    });
  }
}
