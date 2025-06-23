import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/oral_diagnosis_controller.dart';
import 'widgets/jaw_svg.dart';
import 'widgets/legend.dart';

class OralDiagnosisPage extends StatelessWidget {
  const OralDiagnosisPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OralDiagnosisController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        leading: const BackButton(color: AppColors.white),
        title: Text(
          'Oral Diagnosis',
          style: AppTextStyles.header.copyWith(color: AppColors.white),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            SizedBox(
              height: 414,
              child: JawSvg(
                assetPath: 'assets/images/teeth.svg',
                isUpper: true,
              ),
            ),

            const SizedBox(height: 36),
            const Legend(),
          ],
        ),
      ),
    );
  }
}
