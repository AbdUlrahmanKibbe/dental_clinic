import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/view/patint/appointments_approve/widgets/Icon_with_handle.dart';
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/appointments_approve_controller.dart';
import 'widgets/approval_message.dart';
import 'widgets/confirm_button.dart';

class AppointmentsApprovePage extends StatelessWidget {
  const AppointmentsApprovePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AppointmentsApproveController());

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Stack(
        children: [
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
          Positioned(
            top: -5,
            left: 110,
            child: FadeInUpBig(
              duration: const Duration(milliseconds: 200),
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
          Positioned.fill(
            child: Container(color: Colors.black.withOpacity(0.3)),
          ),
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
                  color: const Color(0xFFF6F6F6),
                  child: ListView(
                    controller: scrollController,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 26,
                      vertical: 15,
                    ),
                    children: [
                      FadeInUpBig(
                        duration: const Duration(milliseconds: 250),
                        child: Center(
                          child: IconWithHandle(
                            barWidth: 60,
                            barHeight: 4,
                            barColor: AppColors.textA6A3B8,
                            spacing: 45,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      FadeInUpBig(
                        duration: const Duration(milliseconds: 300),
                        child: const ApprovalMessage(),
                      ),
                      const SizedBox(height: 138),
                      FadeInUpBig(
                        duration: const Duration(milliseconds: 350),
                        child: ConfirmButton(onPressed: controller.onConfirm),
                      ),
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
