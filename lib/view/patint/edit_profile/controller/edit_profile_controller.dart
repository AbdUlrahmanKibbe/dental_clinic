import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
// import 'package:image_picker/image_picker.dart';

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

Future<void> pickFromGallery() async {
    final ImagePicker picker = ImagePicker();
    final XFile? file = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
      maxWidth: 800,
    );
    if (file != null) {
      profileImage.value = file.path;
      print('picked image path: ${file.path}');
    } else {
      print('no image selected.');
    }
  }
}
