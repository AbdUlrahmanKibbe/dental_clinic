import 'package:dental_clinic/routes/app_routes.dart';
import 'package:get/get.dart';

class ForgotPasswordController extends GetxController {
  void resetPassword() {
         Get.toNamed(AppRoutes.opt);
         
    print('Reset password tapped');
  }

  void goBack() {
    Get.back();
  }
}
