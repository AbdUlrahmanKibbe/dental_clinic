
import 'package:dental_clinic/routes/app_routes.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  void login() {
    Get.toNamed(AppRoutes.navigation, arguments: 2);
    print('Login tapped');
  }

  void goToForgotPassword() {
    Get.toNamed(AppRoutes.forgotPassword);
    print('Navigate to Forgot Password');
  }
}
