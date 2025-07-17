
import 'package:get/get.dart';

class HomeController extends GetxController {
  var doctorName = 'Dt. Mustafa Erşahan'.obs;
  var doctorImageUrl = 'assets/images/f_home1.svg'.obs;
  var statusText = 'Dinliyici...'.obs;

  void onMicPressed() {
    print('Mic pressed');
  }
}
