import '../../domain/entities/doctor_availability_entity.dart';

class DoctorAvailabilityModel extends DoctorAvailabilityEntity {
  const DoctorAvailabilityModel({
    required String title,
    required String name,
    required String dateRange,
    required String imagePath,
  }) : super(title: title, name: name, dateRange: dateRange, imagePath: imagePath);
}
