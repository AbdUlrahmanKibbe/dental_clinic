import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/notification_controller.dart';
import 'date_header.dart';
import 'notification_item.dart';

class NotificationList extends GetView<NotificationController> {
  @override
  Widget build(BuildContext context) {
    return Obx(
      () => ListView(
        children: controller.notificationsByDate.entries.expand((entry) {
          final date = entry.key;
          final list = entry.value;
          return [
            DateHeader(dateText: date),
            ...list.map((n) => NotificationItem(notification: n)),
          ];
        }).toList(),
      ),
    );
  }
}
