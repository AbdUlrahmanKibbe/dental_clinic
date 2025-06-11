import 'package:car_parts_store/f/home/data/models/doctor_availability_model.dart';
import 'package:car_parts_store/f/home/data/models/service_model.dart';
import 'package:car_parts_store/f/home/data/models/specialist_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final searchController = TextEditingController();

  final welcomeText = 'Hoşgeldin Ahmed,'.obs;
  final searchPlaceholder = 'Ara...'.obs;

  final specialists = <SpecialistModel>[].obs;
  final services = <ServiceModel>[].obs;
  final doctors = <DoctorAvailabilityModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadData();
  }

  void _loadData() {
    specialists.assignAll([
      const SpecialistModel(
        imagePath: 'assets/images/specialist1.png',
        name: 'Dr. Kawsar Ahmed',
        specialty: 'Dentist Surgeon',
      ),
      const SpecialistModel(
        imagePath: 'assets/images/specialist2.png',
        name: 'Dr. Mahbuba Islam',
        specialty: 'Dentist Surgeon',
      ),
      const SpecialistModel(
        imagePath: 'assets/images/specialist3.png',
        name: 'Dr. Layla Osman',
        specialty: 'Cardiologist',
      ),
    ]);

    services.assignAll([
      const ServiceModel(
        iconPath: 'assets/icons/ic_doctor.svg',
        title: 'Doctor',
      ),
      const ServiceModel(
        iconPath: 'assets/icons/ic_appointment.svg',
        title: 'Appointment',
      ),
      const ServiceModel(
        iconPath: 'assets/icons/ic_prescription.svg',
        title: 'Prescription',
      ),
      const ServiceModel(
        iconPath: 'assets/icons/ic_medicine.svg',
        title: 'Medicine',
      ),
    ]);

    doctors.assignAll([
      const DoctorAvailabilityModel(
        title: 'Looking For Your Dentist\n Specialist Doctor',
        name: 'Dr. Mahbuba Islam',
        dateRange: 'Jun 25 – Mar 28',
        imagePath: 'assets/images/doctor1.png',
      ),
      const DoctorAvailabilityModel(
        title: 'Looking For Your Dentist\n Specialist Doctor',
        name: 'Dr. John Doe',
        dateRange: 'Jun 25 – Mar 28',
        imagePath: 'assets/images/doctor1.png',
      ),
    ]);
  }

  void onBookNowPressed() => Get.snackbar('Booking', 'You pressed BOOK NOW');
  void onContinuePressed() => Get.snackbar('Continue', 'You pressed CONTINUE');

  final currentIndex = 0.obs;
  void changeTab(int idx) => currentIndex.value = idx;
}