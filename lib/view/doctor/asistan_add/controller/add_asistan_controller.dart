
import 'package:get/get.dart';
import 'package:dental_clinic/view/doctor/assistants/controller/assistants_controller.dart';

class AddAsistanController extends GetxController {
  final AssistantsController _asCtrl = Get.find();

  var name  = ''.obs;
  var phone = ''.obs;
  var tcNo  = ''.obs;
  var heart = 'Yok'.obs;
  var sugar = 'Yok'.obs;
  var age   = ''.obs;

  void submit() {
  final newAsst = {
    'name':  name.value,
    'phone': phone.value,
    'tcNo':  tcNo.value,
    'heart': heart.value,
    'sugar': sugar.value,
    'age':   age.value,
    'avatar':'assets/images/img_profile1.png',
  };
  _asCtrl.addAssistant(newAsst);
  Get.back(result: name.value); 
}

}
