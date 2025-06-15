// lib/view/appointments/appointments_page.dart
import 'package:car_parts_store/core/constants/app_colors.dart';
import 'package:car_parts_store/core/constants/app_text_styles.dart';
import 'package:car_parts_store/view/appointments/controller/appointments_controller.dart';
import 'package:car_parts_store/view/appointments_approve/appointments_approve_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'widgets/day_selector.dart';
import 'widgets/slot_box.dart';
import 'widgets/booking_button.dart';

class AppointmentsPage extends StatelessWidget {
  const AppointmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AppointmentsController());

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Stack(
          children: [
            SizedBox(
              width: double.infinity,
              height: MediaQuery.of(context).size.height,
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    height: double.infinity,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF4BB09C), Color(0xFF44B3AC)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  Positioned(
                    top: -33,
                    left: 110,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.asset(
                        'assets/images/doctor3.png',
                        width: 280,
                        height: 300,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              top: 230,
              left: 0,
              right: 0,
              bottom: 0,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(44),
                ),
                child: Container(
                  color: const Color(0XFFF6F6F6),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 26),
                    child: GetBuilder<AppointmentsController>(
                      builder:
                          (_) => Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 20),
                              Text('Mayıs', style: AppTextStyles.subHeader),
                              const SizedBox(height: 12),

                              Obx(
                                () => DaySelector(
                                  days: controller.days,
                                  selectedIndex:
                                      controller.selectedDayIndex.value,
                                  onDaySelected:
                                      (idx) =>
                                          controller.selectedDayIndex.value =
                                              idx,
                                ),
                              ),
                              const SizedBox(height: 26),

                              Text(
                                'Sabah Saatleri',
                                style: AppTextStyles.subHeader,
                              ),
                              const SizedBox(height: 12),

                              Obx(
                                () => SlotBox(
                                  slots: controller.morningSlots,
                                  selected: controller.selectedTimeSlot.value,
                                  onSelect:
                                      (slot) =>
                                          controller.selectedTimeSlot.value =
                                              slot,
                                ),
                              ),
                              const SizedBox(height: 27),

                              Text(
                                'Öğlen Saatleri',
                                style: AppTextStyles.subHeader,
                              ),
                              const SizedBox(height: 12),

                              Obx(
                                () => SlotBox(
                                  slots: controller.afternoonSlots,
                                  selected: controller.selectedTimeSlot.value,
                                  onSelect:
                                      (slot) =>
                                          controller.selectedTimeSlot.value =
                                              slot,
                                ),
                              ),
                              const SizedBox(height: 44),

                              BookingButton(
                                onPressed: () {
                                  Get.to(() => const AppointmentsApprovePage());
                                },
                              ),
                              const SizedBox(height: 29),
                            ],
                          ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
