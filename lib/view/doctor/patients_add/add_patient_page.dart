// lib/view/doctor/patients_add/add_patient_page.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'controller/add_patient_controller.dart';
import 'widgets/patient_field.dart';

class AddPatientPage extends StatelessWidget {
  const AddPatientPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // هنا بنسجّل ونستدعي AddPatientController
    final ctrl = Get.put(AddPatientController());
    final args = Get.arguments;
    final Map<String, String>? patient = args is Map<String, String> ? args : null;
    final isViewOnly = patient != null;

    // إذا جئنا من تفاصيل، نملأ الحقول بقيمه
    if (isViewOnly) {
      ctrl.nameCtrl.text  = patient!['name']!;
      ctrl.phoneCtrl.text = patient['phone']!;
      ctrl.tcCtrl.text    = patient['tcNo']!;
      ctrl.heartCtrl.text = patient['heart']!;
      ctrl.sugarCtrl.text = patient['sugar']!;
      ctrl.ageCtrl.text   = patient['age']!;
    }

    return Scaffold(
      body: Stack(
        children: [
          // الخلفية المتدرجة
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFA399FD), Color(0xFFCBC5FE)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // AppBar مخصص
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  const Spacer(),
                  Text(
                    isViewOnly ? 'Hasta Detay' : 'Hasta Ekle',
                    style: AppTextStyles.header.copyWith(color: Colors.white),
                  ),
                  const Spacer(flex: 2),
                ],
              ),
            ),
          ),

          // صورة البروفايل
          Positioned(
            top: MediaQuery.of(context).padding.top + 64,
            left: 0, right: 0,
            child: Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.asset(
                  patient?['imagePath'] ?? 'assets/images/img_profile1.png',
                  width: 200, height: 200, fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          // Draggable sheet
          DraggableScrollableSheet(
            initialChildSize: 0.57, minChildSize: 0.57, maxChildSize: 1.0,
            builder: (context, scroll) {
              return Container(
                clipBehavior: Clip.antiAlias,
                decoration: const BoxDecoration(
                  color: Color(0xFFF6F6F6),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(44)),
                ),
                child: ListView(
                  controller: scroll,
                  padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
                  children: [
                    PatientField(
                      label: 'İsim Soyisim',
                      icon: Icons.person,
                      controller: ctrl.nameCtrl,
                      readOnly: isViewOnly,
                    ),
                    const SizedBox(height: 16),
                    PatientField(
                      label: 'Telefon Numarası',
                      icon: Icons.phone,
                      controller: ctrl.phoneCtrl,
                      readOnly: isViewOnly,
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 16),
                    PatientField(
                      label: 'T.C Kimlik No',
                      icon: Icons.credit_card,
                      controller: ctrl.tcCtrl,
                      readOnly: isViewOnly,
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 16),
                    PatientField(
                      label: 'Kalp Rahatsızlığı',
                      icon: Icons.favorite,
                      controller: ctrl.heartCtrl,
                      readOnly: isViewOnly,
                    ),
                    const SizedBox(height: 16),
                    PatientField(
                      label: 'Şeker Ve Diyabet',
                      icon: Icons.opacity,
                      controller: ctrl.sugarCtrl,
                      readOnly: isViewOnly,
                    ),
                    const SizedBox(height: 16),
                    PatientField(
                      label: 'Yaş',
                      icon: Icons.calendar_today,
                      controller: ctrl.ageCtrl,
                      readOnly: isViewOnly,
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 32),

                    if (!isViewOnly)
                      SizedBox(
                        height: 56,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),
                          onPressed: ctrl.submit,
                          child: Text(
                            'Hasta Ekle',
                            style: AppTextStyles.button.copyWith(
                              color: Colors.white, fontSize: 16),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
