import 'package:get/get.dart';
import '../../data/models/notification_model.dart';

class NotificationController extends GetxController {
  // map of date headers to list of notifications
  final notificationsByDate = <String, List<NotificationModel>>{}.obs;

  @override
  void onInit() {
    super.onInit();
    _loadNotifications();
  }

  void _loadNotifications() {
    // TODO: load from API or local
    final today = 'Today - 20 Sep, 2020';
    final yesterday = '19 Sep, 2020';

    notificationsByDate[today] = [
      NotificationModel(
        id: 1,
        iconPath: 'assets/icons/ic_calendar.svg',
        title: 'Your have appointment with mahbuba isl-\nam at 9:00 pm today',
        timestamp: 'Just Now',
      ),
      NotificationModel(
        id: 2,
        iconPath: 'assets/icons/ic_calendar.svg',
        title:
            'Completed your profile to be better health consults. Complete Profile',
        timestamp: '25 Minutes ago',
      ),
      NotificationModel(
        id: 3,
        iconPath: 'assets/icons/ic_calendar.svg',
        title: 'Your have appointment with mahbuba isl-\nam at 9:00 pm today',
        timestamp: 'Just Now',
      ),
    ];

    notificationsByDate[yesterday] = [
      NotificationModel(
        id: 4,
        iconPath: 'assets/icons/ic_calendar.svg',
        title: 'Your have appointment with mahbuba isl-\nam at 9:00 pm today',
        timestamp: 'Just Now',
      ),
      NotificationModel(
        id: 5,
        iconPath: 'assets/icons/ic_calendar.svg',
        title:
            'Completed your profile to be better healthconsults. Complete Profile',
        timestamp: '25 Minutes ago',
      ),
      NotificationModel(
        id: 6,
        iconPath: 'assets/icons/ic_calendar.svg',
        title: 'Your have appointment with mahbuba isl-\nam at 9:00 pm today',
        timestamp: 'Just Now',
      ),
    ];
  }
}
