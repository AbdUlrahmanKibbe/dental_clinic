import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/view/patint/oral_diagnosis/controller/oral_diagnosis_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animate_do/animate_do.dart'; 
import 'widgets/jaw_interactive.dart';
import 'widgets/legend.dart';

class OralDiagnosisPage extends StatelessWidget {
  const OralDiagnosisPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(OralDiagnosisController());

    const double tagWidth = 53;
    const double tagHeight = 26;
    const tagDecoration = ShapeDecoration(
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Color(0xFFD0D0D0), width: 1),
        borderRadius: BorderRadius.all(Radius.circular(4)),
      ),
    );
    const tagTextStyle = TextStyle(
      color: Color(0xFF979797),
      fontSize: 12,
      letterSpacing: 1,
    );

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: FadeInUpBig(
          duration: const Duration(milliseconds: 200),
          child: AppBar(
            backgroundColor: AppColors.primary,
            leading: const BackButton(color: AppColors.white),
            title: Text(
              'Oral Diagnöz',
              style: AppTextStyles.header.copyWith(color: AppColors.white),
            ),
            centerTitle: true,
            elevation: 0,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          children: [
            FadeInUpBig(
              duration: const Duration(milliseconds: 250),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const JawInteractive(isUpper: true),
                  Positioned(
                    top: 80,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Container(
                        width: tagWidth,
                        height: tagHeight,
                        alignment: Alignment.center,
                        decoration: tagDecoration,
                        child: const Text(
                          'Üst',
                          style: TextStyle(color: AppColors.white),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            FadeInUpBig(
              duration: const Duration(milliseconds: 300),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: tagWidth,
                      height: tagHeight,
                      alignment: Alignment.center,
                      decoration: tagDecoration,
                      child: const Text('Sol', style: tagTextStyle),
                    ),
                    Container(
                      width: tagWidth,
                      height: tagHeight,
                      alignment: Alignment.center,
                      decoration: tagDecoration,
                      child: const Text('Sağ', style: tagTextStyle),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            FadeInUpBig(
              duration: const Duration(milliseconds: 350),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const JawInteractive(isUpper: false),
                  Positioned(
                    bottom: 80,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Container(
                        width: tagWidth,
                        height: tagHeight,
                        alignment: Alignment.center,
                        decoration: tagDecoration,
                        child: const Text(
                          'Alt',
                          style: TextStyle(color: AppColors.white),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 36),

            FadeInUpBig(
              duration: const Duration(milliseconds: 400),
              child: const Legend(),
            ),
          ],
        ),
      ),
    );
  }
}
