import 'package:dental_clinic/routes/app_routes.dart';
import 'package:get/get.dart';

class AuthWelcomeController extends GetxController {
  void goToRegister() {
    Get.toNamed(AppRoutes.register);
    print('Navigating to Register');
  }

  void goToLogin() {
    Get.toNamed(AppRoutes.login);

    print('Navigating to Login');
  }
}
