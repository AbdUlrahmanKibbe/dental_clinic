
import 'package:car_parts_store/core/data/notification_model.dart';
import 'package:get/get.dart';

class NotificationController extends GetxController {
  final notificationsByDate = <String, List<NotificationModel>>{}.obs;

  @override
  void onInit() {
    super.onInit();
    _loadNotifications();
  }

  void _loadNotifications() {
    final today = 'Bugün';

    notificationsByDate[today] = [
      NotificationModel(
        id: 1,
        iconPath: 'assets/icons/ic_calendar.svg',
        title: 'Bugün saat 21:00 de Mustafa Erşahan ile\n randevunuz var.',
        timestamp: '12 dk önce',
      ),
      NotificationModel(
        id: 2,
        iconPath: 'assets/icons/ic_calendar.svg',
        title:
            'Bugün saat 21:00 de Mustafa Erşahan ile\n randevunuz var.',
        timestamp: '19 dk önce',
      ),
      NotificationModel(
        id: 3,
        iconPath: 'assets/icons/ic_calendar.svg',
        title: 'Katıldığınız için teşekkür ederiz\n Profili tamamla',
        timestamp: '25 dk önce',
      ),
    ];
  }
}
