// lib/view/oral_diagnosis/page/oral_diagnosis_page.dart
import 'package:dental_clinic/view/patint/oral_diagnosis/controller/oral_diagnosis_controller.dart';
import 'package:dental_clinic/view/patint/oral_diagnosis/widgets/jaw_interactive.dart';
import 'package:dental_clinic/view/patint/oral_diagnosis/widgets/legend.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animate_do/animate_do.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';

class OralDiagnosisPage extends StatelessWidget {
  /// إذا true → الطبيب، false → المريض
  final bool editable;

  const OralDiagnosisPage({Key? key, this.editable = false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(OralDiagnosisController());

    const tagW = 53.0, tagH = 26.0;
    const tagDec = ShapeDecoration(
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Color(0xFFD0D0D0), width: 1),
        borderRadius: BorderRadius.all(Radius.circular(4)),
      ),
    );
    const tagTxt = TextStyle(
      color: Color(0xFF979797), fontSize: 12, letterSpacing: 1,
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: FadeInUpBig(
          duration: Duration(milliseconds: 200),
          child: AppBar(
            backgroundColor: AppColors.primary,
            leading: BackButton(color: AppColors.white),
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
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          children: [
            // قوس علوي
            FadeInUpBig(
              duration: Duration(milliseconds: 250),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  JawInteractive(isUpper: true,  editable: editable),
                  Positioned(
                    top: 80,
                    child: Container(
                      width: tagW, height: tagH,
                      alignment: Alignment.center,
                      decoration: tagDec,
                      child: Text('Üst', style: TextStyle(color: AppColors.white)),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24),
            // وسوم اليسار/اليمين
            FadeInUpBig(
              duration: Duration(milliseconds: 300),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: tagW, height: tagH,
                    alignment: Alignment.center,
                    decoration: tagDec,
                    child: Text('Sol', style: tagTxt),
                  ),
                  Container(
                    width: tagW, height: tagH,
                    alignment: Alignment.center,
                    decoration: tagDec,
                    child: Text('Sağ', style: tagTxt),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24),
            // قوس سفلي
            FadeInUpBig(
              duration: Duration(milliseconds: 350),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  JawInteractive(isUpper: false, editable: editable),
                  Positioned(
                    bottom: 80,
                    child: Container(
                      width: tagW, height: tagH,
                      alignment: Alignment.center,
                      decoration: tagDec,
                      child: Text('Alt', style: TextStyle(color: AppColors.white)),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 36),
            FadeInUpBig(
              duration: Duration(milliseconds: 400),
              child: Legend(),
            ),
          ],
        ),
      ),
    );
  }
}
