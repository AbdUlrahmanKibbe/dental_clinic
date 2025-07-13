// lib/view/doctor/tasks_add/controller/add_task_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AddTaskController extends GetxController {
  final RxString selectedAssistant = ''.obs;
  final TextEditingController titleController = TextEditingController();
  final Rx<DateTime?> selectedDate = Rx<DateTime?>(null);
  final TextEditingController descriptionController = TextEditingController();

  final List<String> assistants = ['Dr. A', 'Dr. B', 'Dr. C'];

  void pickAssistant(String name) => selectedAssistant.value = name;
  void pickDate(DateTime d) => selectedDate.value = d;

  /// عند الضغط على "Görev Ekle" نرجع خريطة البيانات
  void submit() {
    final formattedDate = selectedDate.value == null
        ? ''
        : DateFormat('dd-MM-yyyy').format(selectedDate.value!);

    final data = <String, dynamic>{
      'name': selectedAssistant.value.isEmpty ? 'غير محدد' : selectedAssistant.value,
      'title': titleController.text,
      'date': formattedDate,
      'avatar': 'assets/images/img_profile.png', // أو أي صورة افتراضية
    };

    // إرجاع النتيجة إلى الصفحة السابقة
    Get.back(result: data);
  }

  @override
  void onClose() {
    titleController.dispose();
    descriptionController.dispose();
    super.onClose();
  }
}
