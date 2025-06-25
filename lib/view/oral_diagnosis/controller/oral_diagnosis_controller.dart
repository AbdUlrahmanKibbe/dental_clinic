import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OralDiagnosisController extends GetxController {
  final selectedUpperTeeth = <int>[].obs;
  final selectedLowerTeeth = <int>[].obs;

  final customColors = <int, Color>{}.obs;

  void toggleTooth(int id, bool isUpper) {
    final list = isUpper ? selectedUpperTeeth : selectedLowerTeeth;
    if (list.contains(id)) list.remove(id);
    else list.add(id);
  }

  void setToothColor(int id, Color color) {
    customColors[id] = color;
  }
}
