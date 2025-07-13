import 'package:animate_do/animate_do.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/doctor_appointments_controller.dart';
import 'widgets/month_selector.dart';
import 'widgets/doctor_time_slot_card.dart';

class DoctorAppointmentsPage extends StatelessWidget {
  const DoctorAppointmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DoctorAppointmentsController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: FadeInDown(
          duration: const Duration(milliseconds: 200),
          child: AppBar(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            title: Text('Randevular', style: AppTextStyles.header),
            centerTitle: true,
          ),
        ),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),

          // زر الحجز
          FadeInUpBig(
            duration: const Duration(milliseconds: 250),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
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
                  onPressed: () {
                    Get.toNamed(AppRoutes.appointmentCreate);
                  },
                  child: const Text(
                    'Randevu Oluştur',
                    style: AppTextStyles.button,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 17),

          // اسم الشهر
          FadeInUpBig(
            duration: const Duration(milliseconds: 300),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                controller.currentMonthName,
                style: AppTextStyles.subHeader,
              ),
            ),
          ),

          const SizedBox(height: 12),

          // محدد الأيام
          FadeInUpBig(
            duration: const Duration(milliseconds: 350),
            child: Obx(
              () => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: MonthSelector(
                  days: controller.days,
                  selectedIndex: controller.selectedDayIndex.value,
                  onDaySelected:
                      (idx) => controller.selectedDayIndex.value = idx,
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          // القائمة مع الأنميشن
          Expanded(
            child: FadeInUpBig(
              duration: const Duration(milliseconds: 400),
              child: // داخل Expanded → FadeInUpBig → Obx:
                  Obx(() {
                final appts = controller.appointmentsMap;
                final times = appts.keys.toList();
                return ListView.separated(
                  padding: EdgeInsets.zero,
                  itemCount: times.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (_, i) {
                    final time = times[i];
                    final patient = appts[time]!;
                    return DoctorTimeSlotCard(time: time, patient: patient);
                  },
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
