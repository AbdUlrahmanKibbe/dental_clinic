import 'package:get/get.dart';

class EditProfileController extends GetxController {
  final profileImage = ''.obs;

  final name = 'Ahmed Ekrem HAFIZ'.obs;
  final phone = '+90 551 069 15 61'.obs;
  final password = 'Şifrenizi girin'.obs;
  final showPassword = false.obs;
  final gender = 'Erkek'.obs;
  final birthDate = DateTime(2000, 11, 2).obs;

  void saveProfile() {
  }
}
