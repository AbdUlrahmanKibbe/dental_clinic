import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/view/doctor/asistan_add/controller/add_asistan_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'widgets/asistan_field.dart';

class AddAsistanPage extends StatelessWidget {
  const AddAsistanPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(AddAsistanController());
    final nameCtrl = TextEditingController(text: 'Ahmet Ekrem HAFIZ');
    final phoneCtrl = TextEditingController(text: '0551 069 15 61');
    final tcCtrl = TextEditingController(text: '77689754792');
    final heartCtrl = TextEditingController(text: 'Yok');
    final sugarCtrl = TextEditingController(text: 'Yok');
    final ageCtrl = TextEditingController(text: '24');

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFFA399FD), Color(0xFFCBC5FE)],
              ),
            ),
          ),

          // Custom header: back arrow + title, no AppBar
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: const BackButton(color: Colors.white),
                  ),
                  Expanded(
                    child: Text(
                      'Asistan Ekle',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.header.copyWith(color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 40),
                ],
              ),
            ),
          ),

          // Rounded image at fixed position
          Positioned(
            top: MediaQuery.of(context).padding.top + 64,
            left: 0,
            right: 0,
            child: Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.asset(
                  'assets/images/img_profile1.png',
                  width: 210,
                  height: 210,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          // DraggableScrollableSheet allowing full expand to top
          DraggableScrollableSheet(
            initialChildSize: 0.57,
            minChildSize: 0.57,
            maxChildSize: 1.0,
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
                    AsistanField(
                      label: 'İsim Soyisim',
                      icon: Icons.person,
                      controller: nameCtrl,
                    ),
                    const SizedBox(height: 16),
                    AsistanField(
                      label: 'Telefon Numarası',
                      icon: Icons.phone,
                      controller: phoneCtrl,
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 16),
                    AsistanField(
                      label: 'T.C Kimlik No',
                      icon: Icons.credit_card,
                      controller: tcCtrl,
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 16),
                    AsistanField(
                      label: 'Kalp rahatsızlığı',
                      icon: Icons.favorite,
                      controller: heartCtrl,
                    ),
                    const SizedBox(height: 16),
                    AsistanField(
                      label: 'Şeker Ve Diyabet',
                      icon: Icons.opacity,
                      controller: sugarCtrl,
                    ),
                    const SizedBox(height: 16),
                    AsistanField(
                      label: 'Yaş',
                      icon: Icons.calendar_today,
                      controller: ageCtrl,
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 32),
                    SizedBox(
                      height: 56,
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        onPressed: () {
                          ctrl.name.value = nameCtrl.text;
                          ctrl.phone.value = phoneCtrl.text;
                          ctrl.tcNo.value = tcCtrl.text;
                          ctrl.heart.value = heartCtrl.text;
                          ctrl.sugar.value = sugarCtrl.text;
                          ctrl.age.value = ageCtrl.text;
                          ctrl.submit();
                        },
                        child: const Text(
                          'Asistan Ekle',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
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
