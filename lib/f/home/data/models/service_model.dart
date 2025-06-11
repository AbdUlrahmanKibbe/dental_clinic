import '../../domain/entities/service_entity.dart';

class ServiceModel extends ServiceEntity {
  const ServiceModel({
    required String iconPath,
    required String title,
  }) : super(iconPath: iconPath, title: title);
}
