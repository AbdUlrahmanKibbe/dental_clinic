


import 'package:car_parts_store/core/data/notification_entity.dart';

class NotificationModel extends NotificationEntity {
  const NotificationModel({
    required int id,
    required String iconPath,
    required String title,
    required String timestamp,
  }) : super(
          id: id,
          iconPath: iconPath,
          title: title,
          timestamp: timestamp,
        );

  factory NotificationModel.fromJson(Map<String, dynamic> json) => NotificationModel(
        id: json['id'] as int,
        iconPath: json['iconPath'] as String,
        title: json['title'] as String,
        timestamp: json['timestamp'] as String,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'iconPath': iconPath,
        'title': title,
        'timestamp': timestamp,
      };
}