// lib/view/doctor/controller/navigation_controller.dart
import 'package:get/get.dart';

class DoctorNavigationController extends GetxController {
  var currentIndex = 0.obs;

  void changeTab(int index) {
    currentIndex.value = index;
  }
}
