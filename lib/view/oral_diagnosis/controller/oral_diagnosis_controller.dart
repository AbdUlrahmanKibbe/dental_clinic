
import 'package:get/get.dart';

class OralDiagnosisController extends GetxController {
  final selectedUpperTeeth  = <int>[].obs;
  final selectedLowerTeeth  = <int>[].obs;

  void toggleUpperTooth(int index) {
    if (selectedUpperTeeth.contains(index)) {
      selectedUpperTeeth.remove(index);
    } else {
      selectedUpperTeeth.add(index);
    }
  }

  void toggleLowerTooth(int index) {
    if (selectedLowerTeeth.contains(index)) {
      selectedLowerTeeth.remove(index);
    } else {
      selectedLowerTeeth.add(index);
    }
  }
}
