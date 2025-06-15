import 'package:dental_clinic/routes/app_routes.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class OtpController extends GetxController {
  var code = List<String>.filled(4, '').obs;
  var isButtonEnabled = false.obs;

  late List<TextEditingController> textControllers;
  late List<FocusNode> focusNodes;

  @override
  void onInit() {
    super.onInit();
    textControllers = List.generate(4, (_) => TextEditingController());
    focusNodes = List.generate(4, (_) => FocusNode());

    ever(code, (_) {
      isButtonEnabled.value = code.every((e) => e.isNotEmpty);
    });
  }

  void onCodeChanged(String value, int index) {
    if (value.length == 1) {
      code[index] = value;
      if (index < 3) {
        focusNodes[index + 1].requestFocus();
      } else {
        focusNodes[index].unfocus();
      }
    } else if (value.isEmpty) {
      code[index] = '';
      if (index > 0) focusNodes[index - 1].requestFocus();
    }
  }

  void verify() { 
    Get.toNamed(AppRoutes.passwordReset);
  }

  void cancel() {
    Get.back();
  }
}
