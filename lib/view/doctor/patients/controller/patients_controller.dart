// lib/view/doctor/patients/controller/patients_controller.dart
import 'package:get/get.dart';

class PatientsController extends GetxController {
  final RxList<Map<String, String>> _allPatients = <Map<String, String>>[].obs;
  final RxList<Map<String, String>> filteredPatients = <Map<String, String>>[].obs;

  @override
  void onInit() {
    super.onInit();
    _allPatients.assignAll([
      {
        'name':      'Ahmed Hafız',
        'imagePath': 'assets/images/img_profile1.png',
        'avatar':    'assets/images/img_profile1.png',
        'phone':     '+90 551 069 15 61',
        'tcNo':      '77689754792',
        'heart':     'Yok',
        'sugar':     'Yok',
        'age':       '28',
      },
      {
        'name':      'Yaman Hafız',
        'imagePath': 'assets/images/img_profile2.png',
        'avatar':    'assets/images/img_profile2.png',
        'phone':     '+90 533 123 45 67',
        'tcNo':      '12345678901',
        'heart':     'Yok',
        'sugar':     'Var',
        'age':       '32',
      },
      {
        'name':      'Ali Veli',
        'imagePath': 'assets/images/img_profile1.png',
        'avatar':    'assets/images/img_profile1.png',
        'phone':     '+90 545 987 65 43',
        'tcNo':      '10987654321',
        'heart':     'Var',
        'sugar':     'Yok',
        'age':       '40',
      },
      {
        'name':      'Fatma Öz',
        'imagePath': 'assets/images/img_profile2.png',
        'avatar':    'assets/images/img_profile2.png',
        'phone':     '+90 532 246 80 13',
        'tcNo':      '56789012345',
        'heart':     'Yok',
        'sugar':     'Yok',
        'age':       '25',
      },
    ]);
    filteredPatients.assignAll(_allPatients);
  }

  void search(String query) {
    if (query.isEmpty) {
      filteredPatients.assignAll(_allPatients);
    } else {
      filteredPatients.assignAll(
        _allPatients.where((p) =>
          p['name']!.toLowerCase().contains(query.toLowerCase())
        ),
      );
    }
  }

  void addPatient(Map<String, String> newPatient) {
    _allPatients.add(newPatient);
    filteredPatients.add(newPatient);
  }
}
