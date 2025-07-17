// lib/view/doctor/payments/payments_page.dart
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'controller/payments_controller.dart';
import 'widgets/total_debt_circle.dart';
import 'widgets/toggle_payments_buttons.dart';
import 'widgets/payment_card.dart';
import 'widgets/payment_method_dialog.dart';

class PaymentsPage extends StatelessWidget {
  const PaymentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(PaymentsController());

    final historyData = List.generate(3, (_) => {
      'name': 'Ahmed Hafiz',
      'service': 'Çekim',
      'amount': '12.000'
    });
    final pendingData = List.generate(3, (_) => {
      'name': 'Ahmed Hafiz',
      'service': 'Dolgu',
      'amount': '12.000'
    });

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
              style: AppTextStyles.header.copyWith(color: AppColors.whiteFFFFFF),
            ),
            centerTitle: true,
            elevation: 0,
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 25, left: 25, right: 25),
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
                const SizedBox(height: 27),
                FadeInUpBig(
                  duration: const Duration(milliseconds: 350),
                  child: Obx(() => TogglePaymentsButtons(
                    showPending: ctrl.showPending.value,
                    onPending: ctrl.showPendingPayments,
                    onHistory: ctrl.showHistoryPayments,
                  )),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: Obx(() {
              final listData = ctrl.showPending.value ? pendingData : historyData;
              return ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 9),
                itemCount: listData.length,
                itemBuilder: (_, i) {
                  final item = listData[i];
                  final isPending = ctrl.showPending.value;
                  return FadeInUp(
                    duration: Duration(milliseconds: 400 + i * 50),
                    child: PaymentCard(
                      name: item['name']!,
                      serviceType: item['service']!,
                      amountText: '${item['amount']} ₺',
                      buttonLabel: isPending ? 'Öde' : 'Yapıldı',
                      onButtonPressed: () {
                        if (isPending) {
                          showDialog(
                            context: context,
                            builder: (_) => PaymentMethodDialog(
                              onCardSelected: () {
                                // منطق الدفع بالبطاقة
                              },
                            ),
                          );
                        }
                      },
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
