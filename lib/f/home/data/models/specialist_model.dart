import '../../domain/entities/specialist_entity.dart';

class SpecialistModel extends SpecialistEntity {
  const SpecialistModel({
    required String imagePath,
    required String name,
    required String specialty,
  }) : super(imagePath: imagePath, name: name, specialty: specialty);
}
