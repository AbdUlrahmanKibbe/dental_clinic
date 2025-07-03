import 'package:animate_do/animate_do.dart';
import 'package:dental_clinic/view/doctor/appointments_create/widgets/days_selector.dart';
import 'package:dental_clinic/view/doctor/appointments_create/widgets/frequency_selector.dart';
import 'package:dental_clinic/view/doctor/appointments_create/widgets/total_appointments_selector.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'controller/appointment_create_controller.dart';
import 'widgets/patient_selector.dart';
import 'widgets/duration_selector.dart';
import 'widgets/date_selector.dart';
import 'widgets/description_input.dart';
import 'widgets/recurring_option.dart';

class AppointmentCreatePage extends StatelessWidget {
  const AppointmentCreatePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(AppointmentCreateController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: FadeInDown(
          duration: const Duration(milliseconds: 150),
          child: AppBar(
            backgroundColor: AppColors.primary,
            title: Text('Randevu Oluştur', style: AppTextStyles.header),
            centerTitle: true,
            iconTheme: const IconThemeData(color: Colors.white),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FadeInUp(
                duration: const Duration(milliseconds: 200),
                child: const PatientSelector(),
              ),
              const SizedBox(height: 12),
              FadeInUp(
                duration: const Duration(milliseconds: 250),
                child: const DurationSelector(),
              ),
              const SizedBox(height: 12),
              FadeInUp(
                duration: const Duration(milliseconds: 300),
                child: const DateSelector(),
              ),
              const SizedBox(height: 12),
              FadeInUp(
                duration: const Duration(milliseconds: 350),
                child: const DescriptionInput(),
              ),
              const SizedBox(height: 22),
              FadeInUp(
                duration: const Duration(milliseconds: 400),
                child: const RecurringOption(),
              ),
              const SizedBox(height: 17),
              FadeInUp(
                duration: const Duration(milliseconds: 450),
                child: const RecurringOption(),
              ),
              const SizedBox(height: 22),
              FadeInUp(
                duration: const Duration(milliseconds: 500),
                child: const FrequencySelector(),
              ),
              const SizedBox(height: 12),
              FadeInUp(
                duration: const Duration(milliseconds: 550),
                child: const DaysSelector(),
              ),
              const SizedBox(height: 12),
              FadeInUp(
                duration: const Duration(milliseconds: 600),
                child: const TotalAppointmentsSelector(),
              ),
              const SizedBox(height: 74),
              FadeInUp(
                duration: const Duration(milliseconds: 650),
                child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: ctrl.createAppointment,
                    child: const Text(
                      'Randevu Oluştur',
                      style: AppTextStyles.button,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
