import 'package:dental_clinic/routes/app_routes.dart';
import 'package:get/get.dart';

class DoctorHomeController extends GetxController {
  final name = 'Dt. Mustafa Erşahan'.obs;
  final avatarAsset = 'assets/images/specialist1.png'.obs;

  final quickActions =
      <Map<String, dynamic>>[
        {'label': 'Randevular', 'svg': 'ic_calendar_today.svg'},
        {'label': 'Hastalar', 'svg': 'ic_patients.svg'},
        {'label': 'Raporlar', 'svg': 'ic_reports.svg'},
        {'label': 'Görevler', 'svg': 'ic_stock.svg'},
        {'label': 'Asistanlarım', 'svg': 'ic_inventory.svg'},
        {'label': 'Kuponlar', 'svg': 'ic_coupons.svg'},
      ].obs;

  final todayAppointments =
      <Map<String, dynamic>>[
        {
          'patientName': 'Ahmed Hafız',
          'dateTime': DateTime(2025, 7, 7, 10, 33),
        },
        {
          'patientName': 'Ahmed Hafız',
          'dateTime': DateTime(2025, 7, 7, 11, 00),
        },
        {
          'patientName': 'Ahmed Hafız',
          'dateTime': DateTime(2025, 7, 7, 11, 00),
        },
      ].obs;

  void onQuickActionTap(Map<String, dynamic> action) {
    switch (action['label'] as String) {
      case 'Randevular':
        Get.toNamed(AppRoutes.doctorappointments);
        break;
      case 'Hastalar':
        Get.toNamed(AppRoutes.patients);
        break;
      case 'Raporlar':
        Get.toNamed(AppRoutes.reports);
        break;
      case 'Görevler':
        Get.toNamed(AppRoutes.tasks);
        break;
      case 'Asistanlarım':
        Get.toNamed(AppRoutes.assistants);
        break;
      case 'Kuponlar':
        Get.toNamed(AppRoutes.doctor_coupons);
        break;
      default:
        break;
    }
  }

  void onAppointmentTap(Map<String, dynamic> appt) {}

  void onDelay(Map<String, dynamic> appt) {}
}
