// data/models/doctor_model.dart
import '../../domain/entities/doctor_entity.dart';

class DoctorModel extends DoctorEntity {
  const DoctorModel({
    required int id,
    required String name,
    required String specialty,
    required String hospital,
    double? rating,
    int? reviews,
    required String imagePath,
  }) : super(
          id: id,
          name: name,
          specialty: specialty,
          hospital: hospital,
          rating: rating,
          reviews: reviews,
          imagePath: imagePath,
        );

  factory DoctorModel.fromJson(Map<String, dynamic> json) => DoctorModel(
        id: json['id'],
        name: json['name'],
        specialty: json['specialty'],
        hospital: json['hospital'],
        rating: (json['rating'] as num?)?.toDouble(),
        reviews: json['reviews'],
        imagePath: json['imagePath'],
      );
}