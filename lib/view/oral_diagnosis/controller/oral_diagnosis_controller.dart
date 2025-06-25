import 'package:get/get.dart';

class OralDiagnosisController extends GetxController {
  final selectedUpperTeeth = <int>[].obs;
  final selectedLowerTeeth = <int>[].obs;

  void toggleTooth(int id, bool isUpper) {
    final list = isUpper ? selectedUpperTeeth : selectedLowerTeeth;
    if (list.contains(id)) list.remove(id);
    else list.add(id);
  }
}
