import 'package:dental_clinic/routes/app_routes.dart';
import 'package:get/get.dart';

class RegisterController extends GetxController {
  void register() {
    // TODO: ضع هنا منطق التسجيل (API call مثلاً)
    Get.toNamed(AppRoutes.navigation);
  }

  void goToLogin() {
    // TODO: انتقل إلى شاشة تسجيل الدخول
    Get.toNamed(AppRoutes.login);
  }
}
