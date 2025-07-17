import 'package:flutter/material.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';

class PaymentCard extends StatelessWidget {
  final String name;
  final String serviceType;
  final String amountText;
  final String buttonLabel;
  final VoidCallback onButtonPressed;

  const PaymentCard({
    Key? key,
    required this.name,
    required this.serviceType,
    required this.amountText,
    required this.buttonLabel,
    required this.onButtonPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Column(
        children: [
          Container(
            height: 33,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10),
                bottomRight: Radius.circular(10),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // الاسم
                SizedBox(
                  width: 90,
                  child: Center(
                    child: Text(
                      name,
                      style: AppTextStyles.body.copyWith(
                        fontSize: 12,
                        color: AppColors.textA6A3B8,
                        letterSpacing: -0.24,
                        height: 1.2,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                // نوع الخدمة
                SizedBox(
                  width: 60,
                  child: Center(
                    child: Text(
                      serviceType,
                      style: AppTextStyles.body.copyWith(
                        fontSize: 12,
                        color: AppColors.textA6A3B8,
                        letterSpacing: -0.24,
                        height: 1.2,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                // المبلغ
                SizedBox(
                  width: 60,
                  child: Center(
                    child: Text(
                      amountText,
                      style: AppTextStyles.body.copyWith(
                        fontSize: 12,
                        color: AppColors.textA6A3B8,
                        letterSpacing: -0.24,
                        height: 1.2,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                // الزر
                GestureDetector(
                  onTap: onButtonPressed,
                  child: Container(
                    width: 65,
                    height: 21,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color:
                          buttonLabel == 'Öde'
                              ? AppColors.secondaryGradient
                              : AppColors.primary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      buttonLabel,
                      style: AppTextStyles.body.copyWith(
                        fontSize: 12,
                        color: Colors.white,
                        letterSpacing: -0.24,
                        height: 1.2,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // الخط الفاصل
          const Divider(height: 20, thickness: 1, color: AppColors.divider),
        ],
      ),
    );
  }
}
