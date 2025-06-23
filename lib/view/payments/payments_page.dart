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
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        leading: const BackButton(color: AppColors.whiteFFFFFF),
        title: Text(
          'Ödemeler',
          style: AppTextStyles.header.copyWith(color: AppColors.whiteFFFFFF),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            Obx(
              () => Card(
                color: AppColors.whiteFFFFFF,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 35,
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
                      Center(
                        child: TotalDebtCircle(amount: ctrl.totalDebt.value),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 27),

            Obx(
              () => TogglePaymentsButtons(
                showPending: ctrl.showPending.value,
                onPending: ctrl.showPendingPayments,
                onHistory: ctrl.showHistoryPayments,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
