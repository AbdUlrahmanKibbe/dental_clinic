import 'package:get/get.dart';

class PatientProfileController extends GetxController {
  final RxInt selectedTab = 0.obs;
  final RxList<String> notes = <String>[].obs;

  void changeTab(int idx) => selectedTab.value = idx;
  void addNote(String note) => notes.add(note);
}
