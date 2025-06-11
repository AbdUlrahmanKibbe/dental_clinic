import 'package:get/get.dart';
import '../controllers/profile_controller.dart';

class ProfileMenuBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProfileController());
  }
}
