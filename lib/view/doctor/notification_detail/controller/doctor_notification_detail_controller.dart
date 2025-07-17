import 'package:get/get.dart';

class DoctorNotificationDetailController extends GetxController {
  final int notificationCount = 1;

  void onInfoTap() {
    // العودة إلى قائمة الإشعارات للطبيب
    Get.back();
  }

  void onBookTap() {
    // توجيه لطبيب المواعيد مثلاً
    Get.back();
  }
}
