// domain/entities/doctor_entity.dart
class DoctorEntity {
  final int id;
  final String name;
  final String specialty;
  final String hospital;
  final double? rating;
  final int? reviews;
  final String imagePath;

  const DoctorEntity({
    required this.id,
    required this.name,
    required this.specialty,
    required this.hospital,
    this.rating,
    this.reviews,
    required this.imagePath,
  });
}
