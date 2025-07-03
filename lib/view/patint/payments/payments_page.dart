import 'package:animate_do/animate_do.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/payments_controller.dart';
import 'widgets/total_debt_circle.dart';
import 'widgets/toggle_payments_buttons.dart';

class PaymentsPage extends StatelessWidget {
  const PaymentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(PaymentsController());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: FadeInUpBig(
          duration: const Duration(milliseconds: 200),
          child: AppBar(
            backgroundColor: AppColors.primary,
            leading: const BackButton(color: AppColors.whiteFFFFFF),
            title: Text(
              'Ödemeler',
              style: AppTextStyles.header.copyWith(
                color: AppColors.whiteFFFFFF,
              ),
            ),
            centerTitle: true,
            elevation: 0,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            FadeInUpBig(
              duration: const Duration(milliseconds: 250),
              child: Obx(() {
                final debt = ctrl.totalDebt.value;
                final pressed = ctrl.isContainerPressed.value;
                return GestureDetector(
                  onTap: ctrl.toggleContainerPressed,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                    padding: EdgeInsets.symmetric(
                      vertical: pressed ? 20 : 10,
                      horizontal: pressed ? 45 : 35,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.whiteFFFFFF,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: pressed ? 8 : 2,
                          offset: Offset(0, pressed ? 4 : 1),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Toplam Borç',
                          style: AppTextStyles.subHeader.copyWith(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                        Center(child: TotalDebtCircle(amount: debt)),
                      ],
                    ),
                  ),
                );
              }),
            ),

            FadeInUpBig(
              duration: const Duration(milliseconds: 300),
              child: const SizedBox(height: 27),
            ),

            FadeInUpBig(
              duration: const Duration(milliseconds: 350),
              child: Obx(
                () => TogglePaymentsButtons(
                  showPending: ctrl.showPending.value,
                  onPending: ctrl.showPendingPayments,
                  onHistory: ctrl.showHistoryPayments,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
