import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/view/patint/supports/controller/supports_controller.dart';
import 'package:dental_clinic/view/patint/supports/widgets/support_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:animate_do/animate_do.dart'; 

class SupportsPage extends StatelessWidget {
  final bool customHeader;

  const SupportsPage({Key? key, this.customHeader = false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(SupportsController());

   final bool useCustomHeader = customHeader;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: FadeInUpBig(
          duration: const Duration(milliseconds: 200),
          child: AppBar(
            backgroundColor: AppColors.primary,
            automaticallyImplyLeading: false,
            leading: useCustomHeader ? null : const BackButton(color: AppColors.white),
            title: Text(
              useCustomHeader ? 'Mesajlar' : 'Destek',
              style: const TextStyle(color: AppColors.white),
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
