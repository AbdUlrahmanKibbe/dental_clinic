import 'package:get/get.dart';
import 'package:dental_clinic/view/patint/navigation/main_navigation_page.dart';

class NotificationDetailController extends GetxController {
  final int notificationCount = 1;

  void onInfoTap() {
    // نعود للـ MainNavigationPage ونمرّر 0 ليختار التاب "Home"
    Get.offAll(() => MainNavigationPage(), arguments: 0);
  }

  void onBookTap() {
    // نعود للـ MainNavigationPage ونمرّر 1 ليختار التاب "Appointments"
    Get.offAll(() => MainNavigationPage(), arguments: 1);
  }
}
