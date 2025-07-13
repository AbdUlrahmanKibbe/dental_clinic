
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/view/doctor/asistan_add/controller/add_asistan_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddAsistanPage extends StatelessWidget {
  const AddAsistanPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
      final ctrl = Get.put(AddAsistanController());

  final args = Get.arguments;
  Map<String, String>? assistant;

  if (args is Map<String, String>) {
    assistant = args;
  }

    final nameCtrl  = TextEditingController(text: assistant?['name'] ?? '');
    final phoneCtrl = TextEditingController(text: assistant?['phone'] ?? '');
    final tcCtrl    = TextEditingController(text: assistant?['tcNo'] ?? '');
    final heartCtrl = TextEditingController(text: assistant?['heart'] ?? 'Yok');
    final sugarCtrl = TextEditingController(text: assistant?['sugar'] ?? 'Yok');
    final ageCtrl   = TextEditingController(text: assistant?['age'] ?? '');

    final isViewOnly = assistant != null;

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
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: const BackButton(color: Colors.white),
                  ),
                  Expanded(
                    child: Text(
                      isViewOnly ? 'Asistan Detay' : 'Asistan Ekle',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.header.copyWith(color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 40),
                ],
              ),
            ),
          ),
          Positioned(
            top: MediaQuery.of(context).padding.top + 64,
            left: 0,
            right: 0,
            child: Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.asset(
                  assistant?['avatar'] ?? 'assets/images/img_profile1.png',
                  width: 210,
                  height: 210,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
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
                    _buildField('İsim Soyisim', Icons.person, nameCtrl, isViewOnly),
                    const SizedBox(height: 16),
                    _buildField('Telefon Numarası', Icons.phone, phoneCtrl, isViewOnly),
                    const SizedBox(height: 16),
                    _buildField('T.C Kimlik No', Icons.credit_card, tcCtrl, isViewOnly),
                    const SizedBox(height: 16),
                    _buildField('Kalp rahatsızlığı', Icons.favorite, heartCtrl, isViewOnly),
                    const SizedBox(height: 16),
                    _buildField('Şeker Ve Diyabet', Icons.opacity, sugarCtrl, isViewOnly),
                    const SizedBox(height: 16),
                    _buildField('Yaş', Icons.calendar_today, ageCtrl, isViewOnly),
                    const SizedBox(height: 32),
                    if (!isViewOnly)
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

  Widget _buildField(String label, IconData icon, TextEditingController controller, bool readOnly) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.black)),
        const SizedBox(height: 6),
        Container(
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              Icon(icon, color: Colors.grey),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: controller,
                  readOnly: readOnly,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
