import '../../domain/entities/notification_entity.dart';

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
        id: json['id'],
        iconPath: json['iconPath'],
        title: json['title'],
        timestamp: json['timestamp'],
      );
}