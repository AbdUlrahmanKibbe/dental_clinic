import 'package:dental_clinic/routes/app_routes.dart';
import 'package:dental_clinic/view/patint/notification/controller/notification_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'date_header.dart';
import 'notification_item.dart';

class NotificationList extends GetView<NotificationController> {
  const NotificationList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final entries = controller.notificationsByDate.entries.toList();
      return ListView.builder(
        itemCount: entries.length,
        itemBuilder: (ctx, i) {
          final date = entries[i].key;
          final list = entries[i].value;
          // رح نبني DateHeader + العناصر مع onTap
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DateHeader(dateText: date),
              ...list.map(
                (n) => NotificationItem(
                  notification: n,
                  onTap: () {
                    // هون منبّع صفحة التفاصيل
                    Get.toNamed(AppRoutes.notification_detail);
                  },
                ),
              ),
            ],
          );
        },
      );
    });
  }
}
