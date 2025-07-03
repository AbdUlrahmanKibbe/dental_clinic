import 'package:get/get.dart';

class AppointmentsApproveController extends GetxController {
  final doctorName = 'Dr. Mustafa Erşahan'.obs;
  final appointmentDate = '21 Eylül'.obs;
  final appointmentTime = '10:00'.obs;

  void onConfirm() {
    Get.back();
  }
}
