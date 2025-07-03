import 'package:get/get.dart';

class DoctorController extends GetxController {
  final specialists =
      <Map<String, String>>[
        {
          'name': 'Dr. Mustafa Erşahan',
          'datetime': '25-05-2025 | 12:00',
          'image': 'assets/images/specialist2.png',
        },
        {
          'name': 'Dr. Mustafa Erşahan',
          'datetime': '25-05-2025 | 13:00',
          'image': 'assets/images/specialist1.png',
        },
        {
          'name': 'Dr. Mustafa Erşahan',
          'datetime': '25-05-2025 | 13:30',
          'image': 'assets/images/specialist1.png',
        },
        {
          'name': 'Dr. Mustafa Erşahan',
          'datetime': '25-05-2025 | 14:00',
          'image': 'assets/images/specialist1.png',
        },
      ].obs;
}
