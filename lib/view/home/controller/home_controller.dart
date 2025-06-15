
import 'package:get/get.dart';

class HomeController extends GetxController {
  var doctorName = 'Dr. Emad'.obs;
  var doctorImageUrl = 'assets/images/f_home.svg'.obs;
  var statusText = 'Dinliyici...'.obs;

  void onMicPressed() {
    print('Mic pressed');
  }
}
