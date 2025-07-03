// lib/doctor/patients/controller/patients_controller.dart
import 'package:get/get.dart';

class PatientsController extends GetxController {
  final RxList<Map<String, String>> _allPatients = <Map<String, String>>[].obs;
  final RxList<Map<String, String>> filteredPatients =
      <Map<String, String>>[].obs;

  @override
  void onInit() {
    super.onInit();
    // استخدم نفس المسار المحلي لكل المريض
    _allPatients.assignAll([
      {'name': 'Ahmed Hafız', 'imagePath': 'assets/images/img_profile1.png'},
      {'name': 'Yaman Hafız', 'imagePath': 'assets/images/img_profile2.png'},
      {'name': 'Ali Veli', 'imagePath': 'assets/images/img_profile1.png'},
      {'name': 'Fatma Öz', 'imagePath': 'assets/images/img_profile2.png'},
    ]);
    filteredPatients.assignAll(_allPatients);
  }

  void search(String query) {
    if (query.isEmpty) {
      filteredPatients.assignAll(_allPatients);
    } else {
      filteredPatients.assignAll(
        _allPatients.where(
          (p) => p['name']!.toLowerCase().contains(query.toLowerCase()),
        ),
      );
    }
  }
}
