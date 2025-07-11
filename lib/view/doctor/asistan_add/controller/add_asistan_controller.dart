import 'package:get/get.dart';
import 'package:flutter/material.dart';

class AddAsistanController extends GetxController {
  final name = ''.obs;
  final phone = ''.obs;
  final tcNo = ''.obs;
  final heart = 'Yok'.obs;
  final sugar = 'Yok'.obs;
  final age = ''.obs;

  void submit() {
    // TODO: handle submission logic
    debugPrint('Asistan Ekle: ');
    debugPrint('Name: ${name.value}, Phone: ${phone.value}, TC: ${tcNo.value}, Heart: ${heart.value}, Sugar: ${sugar.value}, Age: ${age.value}');
  }
}
