
import 'package:dental_clinic/view/oral_diagnosis/controller/oral_diagnosis_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class JawSvg extends StatelessWidget {
  final String assetPath;

  final bool isUpper;

  const JawSvg({
    required this.assetPath,
    required this.isUpper,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    Get.find<OralDiagnosisController>();

  
      return SvgPicture.asset(
        assetPath,
        width: double.infinity,
        fit: BoxFit.contain,
        placeholderBuilder: (context) => const Center(
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    
  }
}
