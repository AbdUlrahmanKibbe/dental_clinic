import 'package:dental_clinic/routes/app_routes.dart';
import 'package:dental_clinic/view/doctor/patients/controller/patients_controller.dart';
import 'package:dental_clinic/view/doctor/patients/widgets/add_button.dart';
import 'package:dental_clinic/view/doctor/patients/widgets/patient_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:animate_do/animate_do.dart';

class PatientsPage extends StatelessWidget {
  const PatientsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(PatientsController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: FadeInDown(
          duration: const Duration(milliseconds: 200),
          child: AppBar(
            backgroundColor: AppColors.primary,
            elevation: 0,
            centerTitle: true,
            title: Text('Hastalar', style: AppTextStyles.header),
            iconTheme: const IconThemeData(color: AppColors.whiteFFFFFF),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 🔍 Search
            FadeInUp(
              duration: const Duration(milliseconds: 250),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: TextField(
                  onTapOutside: (side) {
                    FocusManager.instance.primaryFocus!.unfocus();
                  },
                  onChanged: ctrl.search,
                  style: AppTextStyles.body,
                  decoration: InputDecoration(
                    icon: const Icon(Icons.search, color: AppColors.textA6A3B8),
                    hintText: 'Ara..',
                    hintStyle: AppTextStyles.inputHint,
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            FadeInUp(
              duration: const Duration(milliseconds: 300),
              child: AddPatientButton(
                onPressed: () {
                  Get.toNamed(AppRoutes.add_patient);
                },
              ),
            ),
            const SizedBox(height: 17),

            // 📋 List
            Expanded(
              child: Obx(() {
                return ListView.builder(
                  itemCount: ctrl.filteredPatients.length,
                  itemBuilder:
                      (_, i) => FadeInUp(
                        duration: Duration(milliseconds: 350 + i * 50),
                        child: PatientItem(patient: ctrl.filteredPatients[i]),
                      ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
