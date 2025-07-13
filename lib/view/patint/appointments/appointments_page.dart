import 'package:animate_do/animate_do.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:dental_clinic/view/patint/appointments/controller/appointments_controller.dart';
import 'package:dental_clinic/view/patint/appointments_approve/appointments_approve_page.dart';
import 'package:flutter/material.dart';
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
      body: Stack(
        children: [
          // Background gradient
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

          // Doctor image with animation without altering position or size
          Positioned(
            left: 110,
            top: -5,
            child: FadeInUpBig(
              duration: const Duration(milliseconds: 150),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  'assets/images/doctor3.png',
                  width: 280,
                  height: 280,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),

          // Draggable sheet with animated content
          DraggableScrollableSheet(
            initialChildSize: 0.7,
            minChildSize: 0.7,
            maxChildSize: 1.0,
            builder: (context, scrollController) {
              return ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(44),
                ),
                child: Container(
                  color: const Color(0XFFF6F6F6),
                  padding: const EdgeInsets.symmetric(horizontal: 26),
                  child: GetBuilder<AppointmentsController>(
                    builder:
                        (_) => ListView(
                          controller: scrollController,
                          padding: const EdgeInsets.only(top: 20, bottom: 30),
                          children: [
                            FadeInUpBig(
                              duration: const Duration(milliseconds: 200),
                              child: Text(
                                controller
                                    .currentMonthName, // يعرض اسم الشهر الحالي تلقائياً مثل: Temmuz
                                style: AppTextStyles.subHeader,
                              ),
                            ),
                            const SizedBox(height: 12),

                            FadeInUpBig(
                              duration: const Duration(milliseconds: 250),
                              child: Obx(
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
                            ),
                            const SizedBox(height: 26),

                            FadeInUpBig(
                              duration: const Duration(milliseconds: 300),
                              child: Text(
                                'Sabah Saatleri',
                                style: AppTextStyles.subHeader,
                              ),
                            ),
                            const SizedBox(height: 12),

                            FadeInUpBig(
                              duration: const Duration(milliseconds: 350),
                              child: Obx(
                                () => SlotBox(
                                  slots: controller.morningSlots,
                                  selected: controller.selectedTimeSlot.value,
                                  onSelect:
                                      (slot) =>
                                          controller.selectedTimeSlot.value =
                                              slot,
                                ),
                              ),
                            ),
                            const SizedBox(height: 27),

                            FadeInUpBig(
                              duration: const Duration(milliseconds: 400),
                              child: Text(
                                'Öğlen Saatleri',
                                style: AppTextStyles.subHeader,
                              ),
                            ),
                            const SizedBox(height: 12),

                            FadeInUpBig(
                              duration: const Duration(milliseconds: 450),
                              child: Obx(
                                () => SlotBox(
                                  slots: controller.afternoonSlots,
                                  selected: controller.selectedTimeSlot.value,
                                  onSelect:
                                      (slot) =>
                                          controller.selectedTimeSlot.value =
                                              slot,
                                ),
                              ),
                            ),
                            const SizedBox(height: 44),

                            FadeInUpBig(
                              duration: const Duration(milliseconds: 500),
                              child: BookingButton(
                                onPressed:
                                    () => Get.to(
                                      () => const AppointmentsApprovePage(),
                                    ),
                              ),
                            ),
                            const SizedBox(height: 29),
                          ],
                        ),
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
