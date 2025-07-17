import 'package:get/get.dart';
import 'package:dental_clinic/core/data/notification_model.dart';

class DoctorNotificationController extends GetxController {
  final roles = ['Hekim', 'Asistan', 'Hasta'];

  final selectedIndex = 0.obs;

  final notificationsByRole =
      <String, Map<String, List<NotificationModel>>>{}.obs;

  @override
  void onInit() {
    super.onInit();
    _loadAllNotifications();
  }

  void _loadAllNotifications() {
    final today = 'Bugün';

    notificationsByRole['Hekim'] = {
      today: [
        NotificationModel(
          id: 1,
          iconPath: 'assets/icons/ic_calendar.svg',
          title:
              'DT. mustafa 14.37 de hasta kazım çay ile implant tedavisi uyguladı. İşlem 15.10 da sona erdi',
          timestamp: '12 dk önce',
        ),
        NotificationModel(
          id: 2,
          iconPath: 'assets/icons/ic_calendar.svg',
          title:
              'DT. mustafa 14.37 de hasta kazım çay ile implant tedavisi uyguladı. İşlem 15.10 da sona erdi',
          timestamp: '12 dk önce',
        ),
        NotificationModel(
          id: 3,
          iconPath: 'assets/icons/ic_calendar.svg',
          title:
              'DT. mustafa 14.37 de hasta kazım çay ile implant tedavisi uyguladı. İşlem 15.10 da sona erdi',
          timestamp: '12 dk önce',
        ),
      ],
    };

    notificationsByRole['Asistan'] = {
      today: [
        NotificationModel(
          id: 1,
          iconPath: 'assets/icons/ic_calendar.svg',
          title:
              'DT. mustafa 14.37 de hasta kazım çay ile implant tedavisi uyguladı. İşlem 15.10 da sona erdi',
          timestamp: '12 dk önce',
        ),
        NotificationModel(
          id: 2,
          iconPath: 'assets/icons/ic_calendar.svg',
          title:
              'DT. mustafa 14.37 de hasta kazım çay ile implant tedavisi uyguladı. İşlem 15.10 da sona erdi',
          timestamp: '12 dk önce',
        ),
        NotificationModel(
          id: 3,
          iconPath: 'assets/icons/ic_calendar.svg',
          title:
              'DT. mustafa 14.37 de hasta kazım çay ile implant tedavisi uyguladı. İşlem 15.10 da sona erdi',
          timestamp: '12 dk önce',
        ),
      ],
    };

    notificationsByRole['Hasta'] = {
      today: [
        NotificationModel(
          id: 1,
          iconPath: 'assets/icons/ic_calendar.svg',
          title:
              'DT. mustafa 14.37 de hasta kazım çay ile implant tedavisi uyguladı. İşlem 15.10 da sona erdi',
          timestamp: '12 dk önce',
        ),
        NotificationModel(
          id: 2,
          iconPath: 'assets/icons/ic_calendar.svg',
          title:
              'DT. mustafa 14.37 de hasta kazım çay ile implant tedavisi uyguladı. İşlem 15.10 da sona erdi',
          timestamp: '12 dk önce',
        ),
       
      ],
    };
  }

  void changeRole(int idx) {
    selectedIndex.value = idx;
  }

  Map<String, List<NotificationModel>> get currentNotificationsByDate {
    final role = roles[selectedIndex.value];
    return notificationsByRole[role] ?? {};
  }
}
