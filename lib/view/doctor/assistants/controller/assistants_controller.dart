import 'package:get/get.dart';

class AssistantsController extends GetxController {
final RxList<Map<String, String>> assistants = <Map<String, String>>[
  {
    'name':  'Ahmed Hafız',
    'avatar': 'assets/images/img_profile1.png',
    'phone': '0551 069 15 61',
    'tcNo':  '77689754792',
    'heart': 'Yok',
    'sugar': 'Yok',
    'age':   '24',
  },
].obs;

  final RxList<Map<String, String>> filtered = <Map<String, String>>[].obs;
  final RxString query = ''.obs;

  @override
  void onInit() {
    super.onInit();
    filtered.assignAll(assistants);
    ever(query, (_) => _filter());
  }

  void setQuery(String q) => query.value = q;

  void _filter() {
    if (query.value.isEmpty) {
      filtered.assignAll(assistants);
    } else {
      filtered.assignAll(assistants.where((a) =>
        a['name']!.toLowerCase().contains(query.value.toLowerCase())
      ));
    }
  }

  void addAssistant(Map<String,String> a) {
    assistants.add(a);
    _filter();
  }
}
