import 'package:animate_do/animate_do.dart';
import 'package:dental_clinic/view/doctor/patient_profile/controller/patient_profile_controller.dart';
import 'package:dental_clinic/view/doctor/patient_profile/widgets/Inputtext_base.dart';
import 'package:dental_clinic/view/doctor/patient_profile/widgets/add_note_button.dart';
import 'package:dental_clinic/view/doctor/patient_profile/widgets/payments_details.dart';
import 'package:dental_clinic/view/doctor/patient_profile/widgets/profile_actions.dart';
import 'package:dental_clinic/view/doctor/patient_profile/widgets/profile_details.dart';
import 'package:dental_clinic/view/doctor/patient_profile/widgets/profile_header.dart';
import 'package:dental_clinic/view/doctor/patient_profile/widgets/profile_tab_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:dental_clinic/core/constants/app_colors.dart';

class PatientProfilePage extends StatelessWidget {
  const PatientProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    // استقبال البيانات من الأرجومنت
    final args = Get.arguments as Map<String, String>? ?? {};
    final imagePath = args['imagePath'] ?? 'assets/images/img_profile1.png';
    final name = args['name'] ?? 'Ahmed Hafiz';
    final phone = args['phone'] ?? '+90 551 069 15 61';

    final ctrl = Get.put(PatientProfileController());

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Stack(
        children: [
          // 1) الخلفية المتدرجة
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFA399FD), Color(0xFFCBC5FE)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // 2) الهيدر الثابت
          Positioned(
            top: 80,
            left: 0,
            right: 0,
            child: FadeInUpBig(
              duration: const Duration(milliseconds: 200),
              child: ProfileHeader(
                imagePath: imagePath,
                name: name,
                phone: phone,
              ),
            ),
          ),

          // 3) الشريحة البيضاء القابلة للسحب
          DraggableScrollableSheet(
            initialChildSize: 0.7,
            minChildSize: 0.7,
            maxChildSize: 1.0,
            builder: (_, scrollController) {
              return ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(44),
                ),
                child: Container(
                  color: const Color(0xFFF6F6F6),

                  child: ListView(
                    controller: scrollController,
                    padding: const EdgeInsets.only(top: 27, bottom: 30),
                    children: [
                      // (1) Profile Actions مع بادينج منفصل
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 26),
                        child: FadeInUpBig(
                          duration: const Duration(milliseconds: 250),
                          child: ProfileActions(phoneNumber: phone),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // (2) Tab Bar مع بادينج منفصل
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 26),
                        child: FadeInUpBig(
                          duration: const Duration(milliseconds: 300),
                          child: ProfileTabBar(onTab: ctrl.changeTab),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // (3) Tab Content بدون بادينج أفقي
                      FadeInUpBig(
                        duration: const Duration(milliseconds: 350),
                        child: Obx(() {
                          if (ctrl.selectedTab.value == 0) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                const SizedBox(height: 6),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 25,
                                  ),
                                  child: const Inputtextbase(),
                                ),
                                const SizedBox(height: 12),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 25,
                                  ),
                                  child: const Inputtextbase(),
                                ),
                                const SizedBox(height: 12),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 25,
                                  ),
                                  child: const Inputtextbase(),
                                ),
                                const SizedBox(height: 38),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 25,
                                  ),
                                  child: AddNoteButton(
                                    onSave: (noteText) {
                                      // تمرير الملاحظة للكنترولر
                                      ctrl.addNote(noteText);
                                    },
                                  ),
                                ),
                              ],
                            );
                          } else if (ctrl.selectedTab.value == 1) {
                            return const ProfileDetails();
                          } else {
                            return PaymentsDetails();
                          }
                        }),
                      ),

                      // مسافة إضافية لو احتجت
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
