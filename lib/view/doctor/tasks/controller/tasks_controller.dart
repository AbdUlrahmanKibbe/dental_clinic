// lib/view/doctor/tasks/controller/tasks_controller.dart
import 'package:get/get.dart';

class TasksController extends GetxController {
  // غيّر Map<String, String> إلى Map<String, dynamic>
  final RxList<Map<String, dynamic>> tasks = <Map<String, dynamic>>[
    {
      'name': 'Ahmed Hafız',
      'title': 'Yeni hasta kaydı',
      'date': '30-07-2025',
      'avatar': 'assets/images/img_profile.png',
    },
    {
      'name': 'Ahmed Hafız',
      'title': 'Yeni hasta kaydı',
      'date': '01-08-2025',
      'avatar': 'assets/images/img_profile.png',
    },
  ].obs;

  void addTask(Map<String, dynamic> task) {
    tasks.add(task);
  }

  void removeTask(int index) => tasks.removeAt(index);
  void clearAll() => tasks.clear();
}
