import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PasswordResetController extends GetxController {
  final password = ''.obs;
  final confirmPassword = ''.obs;

  final TextEditingController passwordCtl = TextEditingController();
  final TextEditingController confirmPasswordCtl = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    passwordCtl.addListener(() => password.value = passwordCtl.text);
    confirmPasswordCtl.addListener(() => confirmPassword.value = confirmPasswordCtl.text);
  }

  bool get canSubmit =>
      password.isNotEmpty && confirmPassword.isNotEmpty && password.value == confirmPassword.value;

  void submit() {
    if (canSubmit) {
      print('Resetting password to: ${password.value}');
    } else {
      Get.snackbar('Error', 'Passwords do not match or are empty');
    }
  }
}
