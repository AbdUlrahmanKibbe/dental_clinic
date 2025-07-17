// lib/view/doctor/patients_add/controller/add_patient_controller.dart
import 'package:dental_clinic/view/doctor/patients/controller/patients_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddPatientController extends GetxController {
  // بدل الـobs للحقل الواحد، بنحتفظ بـ TextEditingController
  final nameCtrl  = TextEditingController();
  final phoneCtrl = TextEditingController();
  final tcCtrl    = TextEditingController();
  final heartCtrl = TextEditingController(text: 'Yok');
  final sugarCtrl = TextEditingController(text: 'Yok');
  final ageCtrl   = TextEditingController();

  @override
  void onClose() {
    // لا تنسى تنظيف الـcontrollers
    nameCtrl.dispose();
    phoneCtrl.dispose();
    tcCtrl.dispose();
    heartCtrl.dispose();
    sugarCtrl.dispose();
    ageCtrl.dispose();
    super.onClose();
  }

  void submit() {
    final newPatient = {
      'name':      nameCtrl.text.trim(),
      'phone':     phoneCtrl.text.trim(),
      'tcNo':      tcCtrl.text.trim(),
      'heart':     heartCtrl.text.trim(),
      'sugar':     sugarCtrl.text.trim(),
      'age':       ageCtrl.text.trim(),
      'avatar':    'assets/images/img_profile1.png',
      'imagePath': 'assets/images/img_profile1.png',
    };

    // نضيفه فعلياً في PatientsController
    final patientsCtrl = Get.find<PatientsController>();
    patientsCtrl.addPatient(newPatient);

    // ثمّ نرجع مع نتيجة (اختياري)
    Get.back(result: newPatient);
  }
}
