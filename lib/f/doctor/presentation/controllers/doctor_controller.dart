// doctor_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/doctor_model.dart';

class DoctorController extends GetxController {
  // Selected area dropdown
  final selectedArea = 'Select Area'.obs;
  final areas = <String>['Select Area', 'Area 1', 'Area 2', 'Area 3'];

  // Search
  final searchController = TextEditingController();
  final searchQuery = ''.obs;

  // Data lists
  final specialists = <DoctorModel>[].obs;
  final availableDoctors = <DoctorModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadData();
  }

  // lib/f/doctor/presentation/controllers/doctor_controller.dart

  void _loadData() {
    specialists.assignAll([
      const DoctorModel(
        id: 1,
        name: 'Dr. Mahbuba Islam',
        specialty: 'Cardiologist',
        hospital: 'Cumilla Medical College',
        rating: 4.8,
        reviews: 59,
        imagePath: 'assets/images/specialist2.png',
      ),
      const DoctorModel(
        id: 2,
        name: 'Dr. Kawsar Ahmed',
        specialty: 'Cardiologist',
        hospital: 'Cumilla Medical College',
        rating: 4.5,
        reviews: 42,
        imagePath: 'assets/images/specialist1.png',
      ),
      const DoctorModel(
        id: 3,
        name: 'Dr. Kawsar Ahmed',
        specialty: 'Cardiologist',
        hospital: 'Cumilla Medical College',
        rating: 4.9,
        reviews: 73,
        imagePath: 'assets/images/specialist1.png',
      ),
      const DoctorModel(
        id: 4,
        name: 'Dr. Kawsar Ahmed',
        specialty: 'Cardiologist',
        hospital: 'Cumilla Medical College',
        rating: 4.7,
        reviews: 58,
        imagePath: 'assets/images/specialist1.png',
      ),
    ]);

    availableDoctors.assignAll([
      // هنا يمكنك كذلك إضافة عدة أطباء متاحين
      const DoctorModel(
        id: 10,
        name: 'Dr. Mahbuba Islam',
        specialty: 'Dentist Specialist',
        hospital: '',
        rating: null,
        reviews: null,
        imagePath: 'assets/images/doctor1.png',
      ),
      // إضافة المزيد حسب الحاجة...
    ]);
  }

  // Updated to accept nullable value
  void onAreaChanged(String? area) {
    if (area != null) selectedArea.value = area;
  }

  void onSearch(String q) => searchQuery.value = q;
  void onBookNow(DoctorModel doc) =>
      Get.snackbar('Booking', 'Booked ${doc.name}');
}
