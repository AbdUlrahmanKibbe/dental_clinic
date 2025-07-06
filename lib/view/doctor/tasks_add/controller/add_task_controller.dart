// lib/view/doctor/tasks_add/controller/add_task_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddTaskController extends GetxController {
  final RxString selectedAssistant = ''.obs;
  final TextEditingController titleController = TextEditingController();
  final Rx<DateTime?> selectedDate = Rx<DateTime?>(null);
  final TextEditingController descriptionController = TextEditingController();

  final List<String> assistants = ['Dr. A', 'Dr. B', 'Dr. C'];

  void pickAssistant(String name) => selectedAssistant.value = name;
  void pickDate(DateTime d) => selectedDate.value = d;

  void submit() {
    final data = {
      'assistant': selectedAssistant.value,
      'title': titleController.text,
      'date': selectedDate.value?.toIso8601String(),
      'description': descriptionController.text,
    };
    Get.back(result: data);
  }

  @override
  void onClose() {
    titleController.dispose();
    descriptionController.dispose();
    super.onClose();
  }
}
