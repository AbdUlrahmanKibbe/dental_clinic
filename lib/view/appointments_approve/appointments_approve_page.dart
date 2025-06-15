import 'package:car_parts_store/core/constants/app_colors.dart';
import 'package:car_parts_store/view/appointments_approve/widgets/Icon_with_handle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/appointments_approve_controller.dart';
import 'widgets/approval_message.dart';
import 'widgets/confirm_button.dart';

class AppointmentsApprovePage extends StatelessWidget {
  const AppointmentsApprovePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AppointmentsApproveController());

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Stack(
          children: [
            // 1) الخلفية التدرّج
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
                  width: 290,
                  height: 310,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            Positioned.fill(
              child: Container(color: Colors.black.withOpacity(0.3)),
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
                  color: const Color(0xFFF6F6F6),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 26),
                    child: Column(
                      children: [
                        const SizedBox(height: 15),
                        Center(
                          child: IconWithHandle(
                            barWidth: 60,
                            barHeight: 4,
                            barColor: AppColors.textA6A3B8,
                            spacing: 45,
                          ),
                        ),
                        const ApprovalMessage(),
                        const SizedBox(height: 138),
                        ConfirmButton(onPressed: controller.onConfirm),
                        const SizedBox(height: 48),
                      ],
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
