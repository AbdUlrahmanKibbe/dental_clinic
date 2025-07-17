import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:dental_clinic/core/constants/app_colors.dart';
import 'package:dental_clinic/core/constants/app_text_styles.dart';
import 'payment_reminder_dialog.dart';

class PaymentMethodDialog extends StatelessWidget {
  final VoidCallback onCardSelected;
  const PaymentMethodDialog({Key? key, required this.onCardSelected})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Container(
        width: 343,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.whiteFFFFFF,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              'assets/icons/payment_card.svg',
              width: 114,
              height: 99,
            ),
            const SizedBox(height: 24),
            Text(
              'Ödeme Yönteminizi Seçin',
              textAlign: TextAlign.center,
              style: AppTextStyles.header.copyWith(
                color: AppColors.textPrimary,
                fontSize: 24,
                fontWeight: FontWeight.bold,
                letterSpacing: -0.29,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                  Future.microtask(() {
                    showDialog(
                      context: context,
                      builder: (_) => const PaymentReminderDialog(),
                    );
                  });
                },
                child: Text(
                  'Nakit',
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.whiteFFFFFF,
                    fontSize: 16,
                    letterSpacing: -0.11,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: AppColors.primary, width: 1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                  onCardSelected();
                },
                child: Text(
                  'Kredi Kartı',
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.primary,
                    fontSize: 16,
                    letterSpacing: -0.11,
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
