import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/view/patint/supports/controller/supports_controller.dart';
import 'package:dental_clinic/view/patint/supports/widgets/support_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animate_do/animate_do.dart'; // ← استيراد الحزمة

class SupportsPage extends StatelessWidget {
  const SupportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(SupportsController());

    return Scaffold(
      backgroundColor: AppColors.background,

      // 1️⃣ AppBar بحركة دخول
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: FadeInUpBig(
          duration: const Duration(milliseconds: 200),
          child: AppBar(
            backgroundColor: AppColors.primary,
            leading: const BackButton(color: AppColors.white),
            title: const Text(
              'Destek',
              style: TextStyle(color: AppColors.white),
            ),
            centerTitle: true,
          ),
        ),
      ),

      body: SafeArea(
        child: Obx(
          () => ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: ctrl.supports.length,
            itemBuilder: (_, idx) {
              // لكل بطاقة تأخير مختلف يبدأ من 250ms ويزيد 50ms لكل idx
              final delayMs = 250 + idx * 50;
              return FadeInUpBig(
                duration: Duration(milliseconds: delayMs),
                child: SupportCard(index: idx),
              );
            },
          ),
        ),
      ),
    );
  }
}
